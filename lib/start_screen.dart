import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class StartScreen extends StatelessWidget {
  const StartScreen(this.startQuiz, {super.key});

  final void Function() startQuiz;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Image.asset(
            'assets/images/quiz-logo.png',
            width: 300,
            color: const Color.fromARGB(255, 23, 118, 142),
          ),

          /*Opacity(
            opacity: 0.6,
            child: Image.asset('assets/images/quiz-logo.png', width: 300),
          ),*/
          /*GoogleFonts.arima(
                color: const Color.fromARGB(255, 67, 15, 208),
                fontSize: 26,
                fontWeight: FontWeight.bold,
              ),*/
          const SizedBox(height: 20),
          Text(
            'Learn Flutter Buddy!',
            style: GoogleFonts.arima(
              color: const Color.fromARGB(255, 8, 19, 87),
              fontSize: 25,
            ),
          ),
          SizedBox(height: 30),
          OutlinedButton.icon(
            onPressed: () {
              startQuiz();
            },
            style: OutlinedButton.styleFrom(
              foregroundColor: const Color.fromARGB(255, 8, 19, 87),
            ),
            icon: Icon(Icons.arrow_circle_right),
            label: Text(
              'Start Quiz',
              style: GoogleFonts.arima(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
