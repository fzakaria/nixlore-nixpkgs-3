From: "Christian Theune" <ct@flyingcircus.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/systemd: restart on changes to /etc/systemd/system.conf
Date: Fri, 16 Feb 2018 13:02:15 +0000
Message-ID: <35036.patch.61d414feabd9@nixpkgs.nixlore.dev>
In-Reply-To: <35036@nixpkgs.nixlore.dev>
References: <35036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35036/commits/61d414feabd97e5c38cdccbaa61094062f7f2b97
X-GitHub-Login: ctheune
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

SystemD is not restarted and thus changed configuration is not applied upon
changes to configuration like this:

  systemd.extraConfig = ''
    RuntimeWatchdogSec=60
  '';

This commit implements a very simple and rough way of doing so. I'm open to
improvements, like: should we pay attention to more config files like the
journal? Should we refactor this in a way that predicts the reload instead of
looking at the result of the activation?

Unfortunately my Perl fu is very limited, so I'm open to suggestions but might
not be able to implement them ...
---
 nixos/modules/system/activation/switch-to-configuration.pl | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/system/activation/switch-to-configuration.pl b/nixos/modules/system/activation/switch-to-configuration.pl
index 87a4ab2a586d..3d8bb971ba86 100644
--- a/nixos/modules/system/activation/switch-to-configuration.pl
+++ b/nixos/modules/system/activation/switch-to-configuration.pl
@@ -330,6 +330,7 @@ foreach my $device (keys %$prevSwaps) {
 
 
 # Should we have systemd re-exec itself?
+my $prevSystemdConfig = abs_path("/etc/systemd/system.conf") or die;
 my $prevSystemd = abs_path("/proc/1/exe") // "/unknown";
 my $newSystemd = abs_path("@systemd@/lib/systemd/systemd") or die;
 my $restartSystemd = $prevSystemd ne $newSystemd;
@@ -383,8 +384,11 @@ my $res = 0;
 print STDERR "activating the configuration...\n";
 system("$out/activate", "$out") == 0 or $res = 2;
 
+my $newSystemdConfig = abs_path("/etc/systemd/system.conf") or die;
+my $reconfigureSystemd = $prevSystemdConfig ne $newSystemdConfig;
+
 # Restart systemd if necessary.
-if ($restartSystemd) {
+if ($restartSystemd || $reconfigureSystemd) {
     print STDERR "restarting systemd...\n";
     system("@systemd@/bin/systemctl", "daemon-reexec") == 0 or $res = 2;
 }
