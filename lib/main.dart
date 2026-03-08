import 'package:flutter/material.dart';
import 'dart:ui';
import 'dart:async';

void main() {
  runApp(const TalhaEliteBusinessApp());
}

class TalhaEliteBusinessApp extends StatelessWidget {
  const TalhaEliteBusinessApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Talha Elite',
      theme: ThemeData(
        useMaterial3: true,
        brightness: Brightness.dark,
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFFFFD700), // Pure Gold
          brightness: Brightness.dark,
          surface: const Color(0xFF0A0A0E),
        ),
        scaffoldBackgroundColor: const Color(0xFF050507),
        fontFamily: 'Georgia',
      ),
      home: const MainNavigationScreen(),
    );
  }
}

class MainNavigationScreen extends StatefulWidget {
  const MainNavigationScreen({super.key});

  @override
  State<MainNavigationScreen> createState() => _MainNavigationScreenState();
}

class _MainNavigationScreenState extends State<MainNavigationScreen> {
  int _selectedIndex = 0;
  
  final List<Widget> _pages = [
    const TalhaEliteDashboard(),
    const PortfolioScreen(),
    const MarketsScreen(),
    const VaultScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(
        index: _selectedIndex,
        children: _pages,
      ),
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          border: Border(top: BorderSide(color: Colors.white.withValues(alpha: 0.05))),
        ),
        child: BottomNavigationBar(
          currentIndex: _selectedIndex,
          onTap: (index) => setState(() => _selectedIndex = index),
          type: BottomNavigationBarType.fixed,
          backgroundColor: const Color(0xFF0A0A0E),
          selectedItemColor: const Color(0xFFFFD700),
          unselectedItemColor: Colors.white24,
          showSelectedLabels: true,
          showUnselectedLabels: false,
          elevation: 0,
          items: const [
            BottomNavigationBarItem(icon: Icon(Icons.analytics_rounded), label: 'Terminal'),
            BottomNavigationBarItem(icon: Icon(Icons.pie_chart_rounded), label: 'Portfolio'),
            BottomNavigationBarItem(icon: Icon(Icons.public_rounded), label: 'Markets'),
            BottomNavigationBarItem(icon: Icon(Icons.security_rounded), label: 'Vault'),
          ],
        ),
      ),
    );
  }
}

// --- TERMINAL / DASHBOARD ---
class TalhaEliteDashboard extends StatefulWidget {
  const TalhaEliteDashboard({super.key});

  @override
  State<TalhaEliteDashboard> createState() => _TalhaEliteDashboardState();
}

class _TalhaEliteDashboardState extends State<TalhaEliteDashboard> with SingleTickerProviderStateMixin {
  double _netWorth = 124500000.00;
  final double _growthRate = 18.42;
  late AnimationController _pulseController;

  @override
  void initState() {
    super.initState();
    _pulseController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 3),
    )..repeat(reverse: true);
    
    Timer.periodic(const Duration(seconds: 5), (timer) {
      if (mounted) {
        setState(() {
          _netWorth += (DateTime.now().second % 10 - 4) * 1250;
        });
      }
    });
  }

  @override
  void dispose() {
    _pulseController.dispose();
    super.dispose();
  }

  void _executeAcquisition() {
    setState(() {
      _netWorth += 5000000;
    });
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: const Text('STRATEGIC ACQUISITION SUCCESSFUL', 
          style: TextStyle(letterSpacing: 2, fontWeight: FontWeight.bold, color: Colors.black)),
        backgroundColor: const Color(0xFFFFD700),
        behavior: SnackBarBehavior.floating,
        margin: const EdgeInsets.all(20),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(4)),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        centerTitle: false,
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('ELITE TERMINAL', 
              style: TextStyle(fontSize: 10, color: Colors.white38, letterSpacing: 3, fontWeight: FontWeight.bold)),
            Text('TALHA JUTT', 
              style: TextStyle(fontSize: 20, color: const Color(0xFFFFD700).withValues(alpha: 0.9), fontWeight: FontWeight.w900, letterSpacing: 1.5)),
          ],
        ),
        actions: [
          IconButton(
            onPressed: () {},
            icon: Stack(
              children: [
                const Icon(Icons.notifications_none_rounded, color: Color(0xFFFFD700)),
                Positioned(
                  right: 0,
                  top: 0,
                  child: Container(width: 8, height: 8, decoration: const BoxDecoration(color: Colors.red, shape: BoxShape.circle)),
                )
              ],
            ),
          ),
          const SizedBox(width: 10),
        ],
      ),
      body: Stack(
        children: [
          AnimatedBuilder(
            animation: _pulseController,
            builder: (context, child) {
              return Positioned(
                top: -150,
                right: -100,
                child: Container(
                  width: 400,
                  height: 400,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    gradient: RadialGradient(
                      colors: [
                        const Color(0xFFFFD700).withValues(alpha: 0.08 * _pulseController.value),
                        Colors.transparent,
                      ],
                    ),
                  ),
                ),
              );
            },
          ),
          SafeArea(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 20),
                  _buildEliteAssetCard(),
                  const SizedBox(height: 32),
                  const _SectionHeader(title: 'MARKET PERFORMANCE'),
                  const SizedBox(height: 16),
                  const _PerformanceChart(),
                  const SizedBox(height: 32),
                  const _SectionHeader(title: 'STRATEGIC PARTNERS'),
                  const SizedBox(height: 16),
                  _buildStrategicPartners(),
                  const SizedBox(height: 32),
                  const _SectionHeader(title: 'REAL-TIME LEDGER'),
                  const SizedBox(height: 16),
                  _buildRecentTransactions(),
                  const SizedBox(height: 100),
                ],
              ),
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _executeAcquisition,
        backgroundColor: const Color(0xFFFFD700),
        foregroundColor: Colors.black,
        elevation: 15,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        child: const Icon(Icons.add_business_rounded, size: 30),
      ),
    );
  }

  Widget _buildEliteAssetCard() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(32),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(24),
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(0xFF1A1A22), Color(0xFF0A0A0E)],
        ),
        border: Border.all(color: const Color(0xFFFFD700).withValues(alpha: 0.15)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.5),
            blurRadius: 30,
            offset: const Offset(0, 20),
          )
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text('NET CAPITAL VALUE', 
                style: TextStyle(color: Colors.white38, letterSpacing: 2, fontSize: 10, fontWeight: FontWeight.bold)),
              _GrowthIndicator(value: _growthRate),
            ],
          ),
          const SizedBox(height: 12),
          Text(
            '\$${_netWorth.toStringAsFixed(2).replaceAllMapped(RegExp(r"(\d{1,3})(?=(\d{3})+(?!\d))"), (Match m) => "${m[1]},")}',
            style: const TextStyle(
              fontSize: 32,
              fontWeight: FontWeight.w100,
              color: Colors.white,
              fontFamily: 'Courier',
            ),
          ),
          const SizedBox(height: 32),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              _buildMetric('LIQUIDITY', '48.5%', Icons.water_drop_outlined),
              _buildMetric('DIVERSIFIED', '82.0%', Icons.pie_chart_outline),
              _buildMetric('RISK', 'LOW', Icons.shield_moon_outlined),
            ],
          )
        ],
      ),
    );
  }

  Widget _buildMetric(String label, String value, IconData icon) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Icon(icon, size: 12, color: const Color(0xFFFFD700).withValues(alpha: 0.6)),
            const SizedBox(width: 4),
            Text(label, style: const TextStyle(color: Colors.white24, fontSize: 9, fontWeight: FontWeight.bold)),
          ],
        ),
        const SizedBox(height: 4),
        Text(value, style: const TextStyle(color: Colors.white, fontSize: 14, fontWeight: FontWeight.bold)),
      ],
    );
  }

  Widget _buildStrategicPartners() {
    final partners = [
      {'name': 'NEURALINK', 'role': 'Tech Node', 'val': '+12%'},
      {'name': 'SPACEX', 'role': 'Logistics', 'val': '+24%'},
      {'name': 'BLACKROCK', 'role': 'Asset Mgt', 'val': '+08%'},
    ];

    return SizedBox(
      height: 100,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: partners.length,
        itemBuilder: (context, index) {
          return Container(
            width: 160,
            margin: const EdgeInsets.only(right: 16),
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: const Color(0xFF1A1A22),
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: Colors.white.withValues(alpha: 0.05)),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(partners[index]['name']!, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
                const SizedBox(height: 4),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(partners[index]['role']!, style: const TextStyle(color: Colors.white38, fontSize: 10)),
                    Text(partners[index]['val']!, style: const TextStyle(color: Colors.greenAccent, fontSize: 10, fontWeight: FontWeight.bold)),
                  ],
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _buildRecentTransactions() {
    return Column(
      children: [
        _transactionItem('Swiss Bank Transfer', '+\$1,200,000', '12:45 PM', true),
        _transactionItem('Equity Acquisition', '-\$450,000', '10:30 AM', false),
        _transactionItem('Crypto Dividends', '+\$85,400', '09:15 AM', true),
      ],
    );
  }

  Widget _transactionItem(String title, String amount, String time, bool isPositive) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: Row(
        children: [
          CircleAvatar(
            backgroundColor: isPositive ? Colors.greenAccent.withValues(alpha: 0.1) : Colors.redAccent.withValues(alpha: 0.1),
            child: Icon(isPositive ? Icons.south_west : Icons.north_east, 
              size: 16, color: isPositive ? Colors.greenAccent : Colors.redAccent),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
                Text(time, style: const TextStyle(color: Colors.white38, fontSize: 11)),
              ],
            ),
          ),
          Text(amount, style: TextStyle(
            color: isPositive ? Colors.greenAccent : Colors.white,
            fontWeight: FontWeight.bold,
            fontFamily: 'Courier',
          )),
        ],
      ),
    );
  }
}

// --- PORTFOLIO SCREEN ---
class PortfolioScreen extends StatelessWidget {
  const PortfolioScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('PORTFOLIO ANALYTICS', style: TextStyle(fontSize: 14, letterSpacing: 2, fontWeight: FontWeight.bold)),
        backgroundColor: Colors.transparent,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          children: [
            _buildAssetCategory('TECHNOLOGY', 0.45, const Color(0xFFFFD700)),
            _buildAssetCategory('REAL ESTATE', 0.30, Colors.blueAccent),
            _buildAssetCategory('CRYPTOCURRENCY', 0.15, Colors.purpleAccent),
            _buildAssetCategory('LIQUID ASSETS', 0.10, Colors.greenAccent),
            const SizedBox(height: 32),
            const _SectionHeader(title: 'TOP HOLDINGS'),
            const SizedBox(height: 16),
            _buildHoldingItem('Tesla Inc.', 'TSLA', '\$45.2M', '+4.2%'),
            _buildHoldingItem('Bitcoin', 'BTC', '\$18.4M', '+12.1%'),
            _buildHoldingItem('Manhattan Plaza', 'PROP', '\$32.0M', '+0.5%'),
            _buildHoldingItem('SpaceX Equity', 'SPCX', '\$25.8M', '+15.4%'),
          ],
        ),
      ),
    );
  }

  Widget _buildAssetCategory(String title, double percent, Color color) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(title, style: const TextStyle(color: Colors.white70, fontSize: 12, fontWeight: FontWeight.bold)),
              Text('${(percent * 100).toInt()}%', style: TextStyle(color: color, fontWeight: FontWeight.bold)),
            ],
          ),
          const SizedBox(height: 8),
          ClipRRect(
            borderRadius: BorderRadius.circular(4),
            child: LinearProgressIndicator(
              value: percent,
              backgroundColor: Colors.white.withValues(alpha: 0.05),
              color: color,
              minHeight: 6,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildHoldingItem(String name, String ticker, String val, String growth) {
    return Card(
      color: const Color(0xFF1A1A22),
      margin: const EdgeInsets.only(bottom: 12),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: ListTile(
        title: Text(name, style: const TextStyle(fontWeight: FontWeight.bold)),
        subtitle: Text(ticker, style: const TextStyle(color: Colors.white38, fontSize: 12)),
        trailing: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Text(val, style: const TextStyle(fontWeight: FontWeight.bold, color: Color(0xFFFFD700))),
            Text(growth, style: const TextStyle(color: Colors.greenAccent, fontSize: 10)),
          ],
        ),
      ),
    );
  }
}

// --- MARKETS SCREEN ---
class MarketsScreen extends StatefulWidget {
  const MarketsScreen({super.key});

  @override
  State<MarketsScreen> createState() => _MarketsScreenState();
}

class _MarketsScreenState extends State<MarketsScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('GLOBAL MARKETS', style: TextStyle(fontSize: 14, letterSpacing: 2, fontWeight: FontWeight.bold)),
        backgroundColor: Colors.transparent,
      ),
      body: ListView(
        padding: const EdgeInsets.all(24),
        children: [
          _buildMarketTicker('NASDAQ 100', '18,245.40', '+1.24%', true),
          _buildMarketTicker('S&P 500', '5,123.30', '+0.85%', true),
          _buildMarketTicker('GOLD (XAU)', '2,350.10', '-0.12%', false),
          _buildMarketTicker('CRUDE OIL', '85.42', '+2.45%', true),
          _buildMarketTicker('BTC / USD', '68,450.00', '+5.12%', true),
          _buildMarketTicker('ETH / USD', '3,450.20', '+3.82%', true),
          const SizedBox(height: 32),
          const _SectionHeader(title: 'LIVE ALERTS'),
          const SizedBox(height: 16),
          _buildAlert('Fed Interest Rate Decision in 2 hours', Icons.info_outline, Colors.blueAccent),
          _buildAlert('Oil surge due to geopolitical tensions', Icons.warning_amber_rounded, Colors.orangeAccent),
        ],
      ),
    );
  }

  Widget _buildMarketTicker(String name, String price, String change, bool isUp) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFF1A1A22),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.white.withValues(alpha: 0.05)),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(name, style: const TextStyle(fontWeight: FontWeight.bold)),
          Row(
            children: [
              Text(price, style: const TextStyle(fontFamily: 'Courier', fontWeight: FontWeight.bold)),
              const SizedBox(width: 12),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: (isUp ? Colors.greenAccent : Colors.redAccent).withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(4),
                ),
                child: Text(change, style: TextStyle(color: isUp ? Colors.greenAccent : Colors.redAccent, fontSize: 10, fontWeight: FontWeight.bold)),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildAlert(String msg, IconData icon, Color color) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.05),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: color.withValues(alpha: 0.2)),
      ),
      child: Row(
        children: [
          Icon(icon, size: 18, color: color),
          const SizedBox(width: 12),
          Expanded(child: Text(msg, style: const TextStyle(fontSize: 12, color: Colors.white70))),
        ],
      ),
    );
  }
}

// --- VAULT / SETTINGS SCREEN ---
class VaultScreen extends StatelessWidget {
  const VaultScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('EXECUTIVE VAULT', style: TextStyle(fontSize: 14, letterSpacing: 2, fontWeight: FontWeight.bold)),
        backgroundColor: Colors.transparent,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          children: [
            const CircleAvatar(
              radius: 50,
              backgroundColor: Color(0xFFFFD700),
              child: Icon(Icons.person, size: 60, color: Colors.black),
            ),
            const SizedBox(height: 16),
            const Text('TALHA JUTT', style: TextStyle(fontSize: 24, fontWeight: FontWeight.w900, letterSpacing: 1.5)),
            const Text('ELITE TIER MEMBER', style: TextStyle(color: Color(0xFFFFD700), letterSpacing: 2, fontSize: 10)),
            const SizedBox(height: 40),
            _buildVaultItem(Icons.fingerprint, 'Biometric Security', 'Active'),
            _buildVaultItem(Icons.vpn_key_outlined, 'Private Keys', 'Encrypted'),
            _buildVaultItem(Icons.account_balance_wallet_outlined, 'Connected Wallets', '3 Active'),
            _buildVaultItem(Icons.history, 'Audit Logs', 'Secure'),
            const SizedBox(height: 32),
            OutlinedButton(
              onPressed: () {},
              style: OutlinedButton.styleFrom(
                side: const BorderSide(color: Colors.redAccent),
                minimumSize: const Size(double.infinity, 50),
              ),
              child: const Text('LOCK TERMINAL', style: TextStyle(color: Colors.redAccent, letterSpacing: 2)),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildVaultItem(IconData icon, String title, String status) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      child: ListTile(
        leading: Icon(icon, color: const Color(0xFFFFD700)),
        title: Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
        trailing: Text(status, style: const TextStyle(color: Colors.white38, fontSize: 12)),
        tileColor: const Color(0xFF1A1A22),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      ),
    );
  }
}

// --- SHARED COMPONENTS ---

class _SectionHeader extends StatelessWidget {
  final String title;
  const _SectionHeader({required this.title});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(title, style: const TextStyle(color: Colors.white, letterSpacing: 1.5, fontWeight: FontWeight.bold, fontSize: 12)),
        const Icon(Icons.arrow_forward_ios_rounded, size: 10, color: Colors.white24),
      ],
    );
  }
}

class _GrowthIndicator extends StatelessWidget {
  final double value;
  const _GrowthIndicator({required this.value});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: Colors.greenAccent.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text('+$value%', 
        style: const TextStyle(color: Colors.greenAccent, fontSize: 12, fontWeight: FontWeight.bold)),
    );
  }
}

class _PerformanceChart extends StatelessWidget {
  const _PerformanceChart();

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 120,
      width: double.infinity,
      decoration: BoxDecoration(
        color: const Color(0xFF1A1A22).withValues(alpha: 0.5),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.white.withValues(alpha: 0.05)),
      ),
      child: CustomPaint(
        painter: SimpleChartPainter(),
      ),
    );
  }
}

class SimpleChartPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = const Color(0xFFFFD700).withValues(alpha: 0.3)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2;

    final path = Path();
    path.moveTo(0, size.height * 0.7);
    path.quadraticBezierTo(size.width * 0.2, size.height * 0.4, size.width * 0.4, size.height * 0.6);
    path.quadraticBezierTo(size.width * 0.6, size.height * 0.8, size.width * 0.8, size.height * 0.3);
    path.lineTo(size.width, size.height * 0.1);

    canvas.drawPath(path, paint);

    final glowPaint = Paint()
      ..color = const Color(0xFFFFD700).withValues(alpha: 0.05)
      ..style = PaintingStyle.fill;
    
    final fillPath = Path.from(path);
    fillPath.lineTo(size.width, size.height);
    fillPath.lineTo(0, size.height);
    fillPath.close();
    canvas.drawPath(fillPath, glowPaint);
  }

  @override
  bool shouldRepaint(CustomPainter oldDelegate) => false;
}
