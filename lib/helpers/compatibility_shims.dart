import 'package:flutter/material.dart';

// Backwards compatibility shims for older TextTheme / ThemeData names
extension TextThemeCompat on TextTheme {
  TextStyle? get bodyText1 => this.bodyLarge;
  TextStyle? get bodyText2 => this.bodyMedium;
  TextStyle? get headline6 => this.titleLarge;
  TextStyle? get headline4 => this.displaySmall;
  TextStyle? get subtitle1 => this.titleMedium;
  TextStyle? get subtitle2 => this.titleSmall;
  TextStyle? get caption => this.bodySmall;
  TextStyle? get button => this.labelLarge;
  TextStyle? get headline5 => this.displayMedium;
  TextStyle? get headline3 => this.displayLarge;
  TextStyle? get headline1 => this.displayLarge;
  TextStyle? get headline2 => this.displayLarge;
  TextStyle? get overline => this.overline;
}

extension ThemeDataCompat on ThemeData {
  Color get backgroundColor => this.colorScheme.background;
  Color get onBackground => this.colorScheme.onBackground;
}

extension ColorSchemeCompat on ColorScheme {
  // older code used primaryVariant / secondaryVariant
  Color get primaryVariantCompat => this.primaryContainer;
  Color get secondaryVariantCompat => this.secondaryContainer ?? this.secondary;
  // expose legacy names to avoid changing many call sites
  Color get primaryVariant => this.primaryContainer;
  Color get secondaryVariant => this.secondaryContainer ?? this.secondary;
  Color get onPrimaryCompat => this.onPrimary;
  Color get onSecondaryCompat => this.onSecondary;
}

// Provide a helper for AppBarTheme.textTheme compatibility
extension AppBarThemeCompat on AppBarTheme {
  // Old AppBarTheme had a TextTheme field called textTheme. New API uses
  // titleTextStyle / toolbarTextStyle. Provide a getter that returns a
  // minimal TextTheme mapping so existing call sites (appBarTheme.textTheme)
  // still compile.
  TextTheme? get textTheme {
    // build a TextTheme using titleTextStyle and toolbarTextStyle if available
    final title = this.titleTextStyle;
    final toolbar = this.toolbarTextStyle;
    if (title == null && toolbar == null) return null;
    return TextTheme(
      // map older headline6 -> titleLarge and bodyText2 -> bodyMedium
      titleLarge: title ?? toolbar,
      bodyMedium: toolbar ?? title,
    );
  }
}

// Minimal DateTimePicker stub to satisfy imports when the package is removed.
// This preserves API surface used in the project: DateTimePicker widget with
// controller, type, firstDate, lastDate, dateMask, dateLabelText, style,
// onChanged, validator.
enum DateTimePickerType { date, time, dateTime }

class DateTimePicker extends StatelessWidget {
  final TextEditingController? controller;
  final DateTimePickerType? type;
  final DateTime? firstDate;
  final DateTime? lastDate;
  final String? dateMask;
  final String? dateLabelText;
  final TextStyle? style;
  final void Function(String)? onChanged;
  final String? Function(String?)? validator;
  final bool? use24HourFormat;
  final Locale? locale;
  final String? initialValue;
  final TextAlign? textAlign;

  const DateTimePicker({
    Key? key,
    this.controller,
    this.type,
    this.firstDate,
    this.lastDate,
    this.dateMask,
    this.dateLabelText,
    this.style,
    this.onChanged,
    this.validator,
    this.use24HourFormat,
    this.locale,
    this.initialValue,
    this.textAlign,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      style: style,
      decoration: InputDecoration(labelText: dateLabelText),
      onChanged: onChanged,
      validator: validator,
    );
  }
}
