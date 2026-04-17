import 'package:flutter/material.dart';

class CalculatorScreen extends StatefulWidget {
  @override
  CalculatorScreenState createState() => CalculatorScreenState();
}

class CalculatorScreenState extends State<CalculatorScreen> {
  TextEditingController firstController = TextEditingController();
  TextEditingController secondController = TextEditingController();

  double result = 0;

  double get firstValue => double.tryParse(firstController.text) ?? 0;
  double get secondValue => double.tryParse(secondController.text) ?? 0;

  void resetCalculator() {
    setState(() {
      firstController.clear();
      secondController.clear();
      result = 0;
    });
  }

  Widget calcButton(String text, Function() onPressed) {
    return ElevatedButton(
      style: ElevatedButton.styleFrom(
        shape: const CircleBorder(),
        padding: const EdgeInsets.all(20),
        backgroundColor: Colors.white.withOpacity(0.9),
        elevation: 8,
        shadowColor: Colors.pink.shade100,
      ),
      onPressed: onPressed,
      child: Text(
        text,
        style: TextStyle(
          fontSize: 32,
          color: Colors.pink.shade400,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Color(0xFFFFF0F5),
              Color(0xFFFFE4E1),
              Color(0xFFFFDAB9),
            ],
          ),
        ),
        child: SafeArea(
          child: Scaffold(
            backgroundColor: Colors.transparent,
            appBar: AppBar(
              title: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Icon(Icons.star, color: Colors.pinkAccent, size: 28),
                  const SizedBox(width: 8),
                  const Text(
                    'CALCULATOR',
                    style: TextStyle(
                      fontWeight: FontWeight.w600,
                      letterSpacing: 1.2,
                    ),
                  ),
                ],
              ),
              centerTitle: true,
              backgroundColor: Colors.white.withOpacity(0.3),
              elevation: 0,
              foregroundColor: Colors.pink.shade800,
              flexibleSpace: Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [
                      Colors.pink.shade50.withOpacity(0.5),
                      Colors.pinkAccent.withOpacity(0.3),
                    ],
                  ),
                ),
              ),
            ),
            body: Padding(
              padding: const EdgeInsets.all(24),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  TextField(
                    controller: firstController,
                    keyboardType: TextInputType.number,
                    decoration: InputDecoration(
                      labelText: 'первое число',
                      labelStyle: TextStyle(color: Colors.pink.shade400),
                      filled: true,
                      fillColor: Colors.white.withOpacity(0.7),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(28),
                        borderSide: BorderSide.none,
                      ),
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(28),
                        borderSide: BorderSide(color: Colors.pink.shade100),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(28),
                        borderSide: BorderSide(color: Colors.pink.shade300, width: 2),
                      ),
                      prefixIcon: Icon(Icons.numbers, color: Colors.pink.shade300),
                    ),
                  ),
                  const SizedBox(height: 20),
                  TextField(
                    controller: secondController,
                    keyboardType: TextInputType.number,
                    decoration: InputDecoration(
                      labelText: 'второе число',
                      labelStyle: TextStyle(color: Colors.pink.shade400),
                      filled: true,
                      fillColor: Colors.white.withOpacity(0.7),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(28),
                        borderSide: BorderSide.none,
                      ),
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(28),
                        borderSide: BorderSide(color: Colors.pink.shade100),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(28),
                        borderSide: BorderSide(color: Colors.pink.shade300, width: 2),
                      ),
                      prefixIcon: Icon(Icons.numbers, color: Colors.pink.shade300),
                    ),
                  ),
                  const SizedBox(height: 32),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      calcButton('+', () {
                        setState(() {
                          result = firstValue + secondValue;
                        });
                      }),
                      calcButton('-', () {
                        setState(() {
                          result = firstValue - secondValue;
                        });
                      }),
                      calcButton('×', () {
                        setState(() {
                          result = firstValue * secondValue;
                        });
                      }),
                      calcButton('÷', () {
                        setState(() {
                          result = secondValue == 0 ? 0 : firstValue / secondValue;
                        });
                      }),
                    ],
                  ),
                  const SizedBox(height: 28),
                  SizedBox(
                    width: 200,
                    height: 55,
                    child: ElevatedButton.icon(
                      onPressed: resetCalculator,
                      icon: const Icon(Icons.refresh, size: 26),
                      label: const Text(
                        'Сбросить всё',
                        style: TextStyle(fontSize: 20, fontWeight: FontWeight.w500),
                      ),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.pink.shade200,
                        foregroundColor: Colors.white,
                        elevation: 6,
                        shadowColor: Colors.pink.shade100,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(40),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 36),
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.symmetric(vertical: 24, horizontal: 16),
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: [Colors.white.withOpacity(0.8), Colors.pink.shade50.withOpacity(0.8)],
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                      ),
                      borderRadius: BorderRadius.circular(40),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.pink.shade100,
                          blurRadius: 12,
                          offset: const Offset(0, 5),
                        ),
                      ],
                      border: Border.all(color: Colors.white, width: 2),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.star, color: Colors.pink.shade300, size: 30),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Text(
                            'Результат: $result',
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              fontSize: 28,
                              fontWeight: FontWeight.bold,
                              color: Colors.pink.shade800,
                              shadows: [
                                Shadow(
                                  blurRadius: 4,
                                  color: Colors.pink.shade100,
                                  offset: const Offset(1, 1),
                                ),
                              ],
                            ),
                          ),
                        ),
                        Icon(Icons.star, color: Colors.pink.shade300, size: 30),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}