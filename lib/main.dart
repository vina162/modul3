import 'package:flutter/material.dart';

void main() {
  runApp(const WeatherApp());
}

class WeatherApp extends StatelessWidget {
  const WeatherApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Tugas Cuaca',
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        backgroundColor: Colors.white,
        appBar: AppBar(
          backgroundColor: Colors.pink[100],
          title: const Text('Cuaca Hari Ini'),
          centerTitle: true,
        ),
        body: const WeatherScreen(),
      ),
    );
  }
}

class WeatherScreen extends StatelessWidget {
  const WeatherScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: [
        const SizedBox(height: 30),

        // Nama Kota
        const Text(
          'Malang',
          style: TextStyle(
            fontSize: 28,
            fontWeight: FontWeight.bold,
          ),
        ),

        // Suhu utama
        const Text(
          '25°',
          style: TextStyle(
            fontSize: 100,
            fontWeight: FontWeight.bold,
          ),
        ),

        const SizedBox(height: 40),

        // Baris ikon dan suhu
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: const [
            WeatherItem(
              day: 'Minggu',
              icon: Icons.sunny,
              temp: '20°C',
            ),
            WeatherItem(
              day: 'Senin',
              icon: Icons.cloudy_snowing,
              temp: '23°C',
            ),
            WeatherItem(
              day: 'Selasa',
              icon: Icons.cloud,
              temp: '22°C',
            ),
          ],
        ),

        const SizedBox(height: 30),
      ],
    );
  }
}

class WeatherItem extends StatelessWidget {
  final String day;
  final IconData icon;
  final String temp;

  const WeatherItem({
    super.key,
    required this.day,
    required this.icon,
    required this.temp,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          day,
          style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
        ),
        const SizedBox(height: 5),
        Icon(icon, size: 30),
        const SizedBox(height: 5),
        Text(
          temp,
          style: const TextStyle(fontSize: 15),
        ),
      ],
    );
  }
}
