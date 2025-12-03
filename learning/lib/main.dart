import 'package:flutter/material.dart';
import 'package:learning/dark_theme.dart';
import 'package:learning/theme_provider.dart';
import 'package:provider/provider.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [ChangeNotifierProvider(create: (_) => ThemeChanger())],
      child: Builder(
        builder: (BuildContext context) {
          final themeChanger = Provider.of<ThemeChanger>(context);
          return MaterialApp(
            title: 'Flutter Demo',
            themeMode: themeChanger.themeMode,
            debugShowCheckedModeBanner: false,
            theme: ThemeData(
              brightness: Brightness.light,
              primaryColor: Colors.red,
              primarySwatch: Colors.red,
              appBarTheme: AppBarTheme(backgroundColor: Colors.black),
            ),
            darkTheme: ThemeData(
              brightness: Brightness.dark,
              primaryColor: Colors.deepPurple,
              primarySwatch: Colors.deepPurple,
            ),
            highContrastDarkTheme: ThemeData(),
            home: DarkThemeScreen(),
          );
        },
      ),
    );
  }
}
