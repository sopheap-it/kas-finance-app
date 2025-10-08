import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../providers/auth_provider.dart';

class DashboardHeader extends StatelessWidget {
  const DashboardHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<AuthProvider>(
      builder: (context, authProvider, child) {
        final user = authProvider.user;
        final theme = Theme.of(context);
        final isGuest = authProvider.isGuestMode;

        return Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  isGuest ? 'Welcome to' : 'Welcome back,',
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: theme.colorScheme.onSurface.withOpacity(0.7),
                  ),
                ),
                Text(
                  isGuest
                      ? 'KAS Finance'
                      : (user?.displayName ??
                            (user?.email != null
                                ? user!.email.split('@').first
                                : 'User')),
                  style: theme.textTheme.headlineMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ),
                if (isGuest)
                  Text(
                    'Explore the app as a guest',
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: theme.colorScheme.onSurface.withOpacity(0.6),
                    ),
                  ),
              ],
            ),
            // if (isGuest)
            //   Container(
            //     padding: const EdgeInsets.symmetric(
            //       horizontal: 12,
            //       vertical: 6,
            //     ),
            //     decoration: BoxDecoration(
            //       color: theme.colorScheme.primary.withOpacity(0.1),
            //       borderRadius: BorderRadius.circular(20),
            //       border: Border.all(
            //         color: theme.colorScheme.primary.withOpacity(0.3),
            //       ),
            //     ),
            //     child: Text(
            //       'Guest',
            //       style: theme.textTheme.bodySmall?.copyWith(
            //         color: theme.colorScheme.primary,
            //         fontWeight: FontWeight.w600,
            //       ),
            //     ),
            //   )
            // else
            //   InkWell(
            //     onTap: () => Navigator.of(context).push(
            //       MaterialPageRoute<void>(
            //         builder: (_) => const _ProfileScreen(),
            //       ),
            //     ),
            //     child: CircleAvatar(
            //       radius: 24,
            //       backgroundColor: theme.colorScheme.primary,
            //       backgroundImage: user?.photoURL != null
            //           ? NetworkImage(user!.photoURL!)
            //           : null,
            //       child: user?.photoURL == null
            //           ? Text(
            //               ((user?.displayName ?? user?.email ?? 'U').substring(
            //                 0,
            //                 1,
            //               )).toUpperCase(),
            //               style: const TextStyle(
            //                 color: Colors.white,
            //                 fontWeight: FontWeight.bold,
            //               ),
            //             )
            //           : null,
            //     ),
            //   ),
          ],
        );
      },
    );
  }
}

// Lightweight profile screen with sign-out
class _ProfileScreen extends StatelessWidget {
  const _ProfileScreen();

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final auth = Provider.of<AuthProvider>(context, listen: false);
    final user = auth.user;

    return Scaffold(
      appBar: AppBar(title: const Text('Profile')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                CircleAvatar(
                  radius: 32,
                  backgroundColor: theme.colorScheme.primary,
                  backgroundImage: user?.photoURL != null
                      ? NetworkImage(user!.photoURL!)
                      : null,
                  child: user?.photoURL == null
                      ? Text(
                          ((user?.displayName ?? user?.email ?? 'U').substring(
                            0,
                            1,
                          )).toUpperCase(),
                          style: const TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                            fontSize: 20,
                          ),
                        )
                      : null,
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        user?.displayName ??
                            user?.email.split('@').first ??
                            'User',
                        style: theme.textTheme.titleLarge?.copyWith(
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      if (user?.email != null)
                        Text(user!.email, style: theme.textTheme.bodyMedium),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 24),
            ElevatedButton.icon(
              onPressed: () async {
                await auth.signOut();
                if (context.mounted) {
                  Navigator.of(context).pop();
                }
              },
              icon: const Icon(Icons.logout),
              label: const Text('Sign out'),
            ),
          ],
        ),
      ),
    );
  }
}
