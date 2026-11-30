import 'package:flutter/material.dart';

void main() {
  runApp(const SmartHealthApp());
}

class SmartHealthApp extends StatelessWidget {
  const SmartHealthApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'SmartHealth',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.pink),
        useMaterial3: true,
      ),
      home: const SplashScreen(),
    );
  }
}

//soal1

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    _pindahHalaman();
  }

  Future<void> _pindahHalaman() async {
    await Future.delayed(const Duration(seconds: 3));
    if (!mounted) return;
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (context) => const MainPage()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      backgroundColor: Colors.white,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.health_and_safety, size: 100, color: Colors.red),
            SizedBox(height: 16),
            Text(
              'SmartHealth',
              style: TextStyle(
                fontSize: 36,
                fontWeight: FontWeight.bold,
                color: Color.fromARGB(255, 20, 20, 20),
              ),
            ),
            SizedBox(height: 8),
            Text(
              'Pelayanan Mudah, Masyarakat Sehat',
              style: TextStyle(fontSize: 16),
            ),
            SizedBox(height: 32),
            CircularProgressIndicator(color: Colors.pink),
          ],
        ),
      ),
    );
  }
}

//soal2

class InfoCard extends StatelessWidget {
  const InfoCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.blue.shade50,
        borderRadius: BorderRadius.circular(12),
      ),
      child: const Row(
        children: [
          Icon(Icons.health_and_safety, size: 48, color: Colors.red),
          SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Smart Health',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
                SizedBox(height: 4),
                Text('Layanan Kesehatan Masyarakat.'),
              ],
            ),
          ),
        ],
      ),
    );
  }
}


class BerandaPage extends StatelessWidget {
  const BerandaPage({super.key});

  @override
  Widget build(BuildContext context) {
    return const Padding(
      padding: EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          InfoCard(),
        ],
      ),
    );
  }
}

//soal3

class PendaftaranPage extends StatefulWidget {
  const PendaftaranPage({super.key});

  @override
  State<PendaftaranPage> createState() => _PendaftaranPageState();
}

class _PendaftaranPageState extends State<PendaftaranPage> {
  final TextEditingController _namaController =
      TextEditingController(text: 'Andi Pratama');
  final TextEditingController _usiaController =
      TextEditingController(text: '21');
  final TextEditingController _teleponController =
      TextEditingController(text: '081234567890');
  final TextEditingController _alamatController =
      TextEditingController(text: 'Jalan Sukajadi, Bandung');
  final TextEditingController _keluhanController = TextEditingController(
      text: 'Mengalami demam dan sakit kepala selama dua hari.');

  @override
  void dispose() {
    _namaController.dispose();
    _usiaController.dispose();
    _teleponController.dispose();
    _alamatController.dispose();
    _keluhanController.dispose();
    super.dispose();
  }

  //soal4

  void _dataBelumLengkap() {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Seluruh Data Pasien Wajib diisi'),
        duration: Duration(seconds: 3),
        backgroundColor: Color.fromARGB(255, 250, 53, 18),
      ),
    );
  }

  void _dataLengkap() {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Pendaftaran Pasien Berhasil'),
        duration: Duration(seconds: 3),
        backgroundColor: Color.fromARGB(255, 64, 221, 17),
      ),
    );
  }

  void _daftar() {
    final lengkap = _namaController.text.trim().isNotEmpty &&
        _usiaController.text.trim().isNotEmpty &&
        _teleponController.text.trim().isNotEmpty &&
        _alamatController.text.trim().isNotEmpty &&
        _keluhanController.text.trim().isNotEmpty;

    if (lengkap) {
      _dataLengkap();
    } else {
      _dataBelumLengkap();
    }
  }

  //soal5

  void _konfirmasiPembatalan() {
    final nama = _namaController.text.trim().isEmpty
        ? 'ini'
        : _namaController.text.trim();

    showDialog(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          title: const Text('Konfirmasi Pembatalan'),
          content: Text(
              'Apakah Anda yakin ingin membatalkan pendaftaran pasien $nama?'),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(dialogContext); // tutup tanpa mengubah form
              },
              child: const Text('TIDAK'),
            ),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.red,
                foregroundColor: Colors.white,
              ),
              onPressed: () {
                _namaController.clear();
                _usiaController.clear();
                _teleponController.clear();
                _alamatController.clear();
                _keluhanController.clear();
                Navigator.pop(dialogContext); // tutup dialog
              },
              child: const Text('YA, BATALKAN'),
            ),
          ],
        );
      },
    );
  }

  Widget _field({
    required String label,
    required TextEditingController controller,
    TextInputType keyboardType = TextInputType.text,
    int maxLines = 1,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: const TextStyle(fontWeight: FontWeight.bold)),
        const SizedBox(height: 4),
        TextField(
          controller: controller,
          keyboardType: keyboardType,
          maxLines: maxLines,
          decoration: const InputDecoration(border: OutlineInputBorder()),
        ),
        const SizedBox(height: 12),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const InfoCard(),
            const SizedBox(height: 16),

            //soal3
            _field(label: 'Nama Pasien', controller: _namaController),
            _field(
              label: 'Usia',
              controller: _usiaController,
              keyboardType: TextInputType.number,
            ),
            _field(
              label: 'Nomor Telepon',
              controller: _teleponController,
              keyboardType: TextInputType.phone,
            ),
            _field(
              label: 'Alamat',
              controller: _alamatController,
              maxLines: 3,
            ),
            _field(
              label: 'Keluhan Kesehatan',
              controller: _keluhanController,
              maxLines: 4,
            ),
          ],
        ),
      ),

      //soal6
      bottomNavigationBar: BottomAppBar(
        child: Row(
          children: [
            Expanded(
              child: ElevatedButton.icon(
                onPressed: _daftar,
                icon: const Icon(Icons.send),
                label: const Text('Daftar'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.pink,
                  foregroundColor: Colors.white,
                ),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: OutlinedButton.icon(
                onPressed: _konfirmasiPembatalan,
                icon: const Icon(Icons.delete_outline),
                label: const Text('Reset Form'),
                style: OutlinedButton.styleFrom(foregroundColor: Colors.red),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

//soal7

class MainPage extends StatefulWidget {
  const MainPage({super.key});

  @override
  State<MainPage> createState() => _MainPageState();
}

class _MainPageState extends State<MainPage> {
  int _currentIndex = 0;

  final List<Widget> _pages = const [
    BerandaPage(),
    PendaftaranPage(),
    ProfilPage(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('SmartHealth'),
        backgroundColor: Colors. pink,
        foregroundColor: Colors.white,
      ),
      // IndexedStack menjaga isi form tetap ada saat pindah menu
      body: IndexedStack(
        index: _currentIndex,
        children: _pages,
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        selectedItemColor: Colors.blue,
        onTap: (index) {
          setState(() {
            _currentIndex = index;
          });
        },
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Beranda'),
          BottomNavigationBarItem(
              icon: Icon(Icons.assignment), label: 'Pendaftaran'),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profil'),
        ],
      ),
    );
  }
}

class ProfilPage extends StatelessWidget {
  const ProfilPage({super.key});

  @override
  Widget build(BuildContext context) {
    return const Center(
      child: Padding(
        padding: EdgeInsets.all(24),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.person, size: 100, color: Colors.blue),
            SizedBox(height: 16),
            Text(
              'SmartHealth',
              style: TextStyle(
                fontSize: 32,
                fontWeight: FontWeight.bold,
                color: Color.fromARGB(255, 27, 27, 27),
              ),
            ),
            SizedBox(height: 12),
            Text(
              'Menampilkan identitas Mahasiswa.',
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}