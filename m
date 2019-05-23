From: "Travis Athougies" <travis@athougies.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 53/80] Enable sysctl on boot and activate configuration when switching
Date: Thu, 23 May 2019 20:55:02 +0000
Message-ID: <61972.patch.6b1dc8cb378e@nixpkgs.nixlore.dev>
In-Reply-To: <61972@nixpkgs.nixlore.dev>
References: <61972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61972/commits/6b1dc8cb378ef25c00e7a7f542403d3feb0ce66c
X-GitHub-Login: tathougies
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/config/sysctl.nix                     | 13 ++++++++++++-
 .../activation/switch-to-configuration-runit.pl     |  3 +++
 2 files changed, 15 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/config/sysctl.nix b/nixos/modules/config/sysctl.nix
index 74bff602a477..21ac655525b5 100644
--- a/nixos/modules/config/sysctl.nix
+++ b/nixos/modules/config/sysctl.nix
@@ -1,4 +1,4 @@
-{ config, lib, ... }:
+{ pkgs, config, lib, ... }:
 
 with lib;
 
@@ -52,6 +52,17 @@ in
         restartTriggers = [ config.environment.etc."sysctl.d/nixos.conf".source ];
       };
 
+    runit.services.sysctl = {
+      script = ''
+        while true; do
+          sysctl --system
+
+          inotifywait /etc/sysctl.d/
+        done
+      '';
+      path = [ pkgs.procps pkgs.inotify-tools ];
+    };
+
     # Enable hardlink and symlink restrictions.  See
     # https://git.kernel.org/cgit/linux/kernel/git/torvalds/linux.git/commit/?id=800179c9b8a1e796e441674776d11cd4c05d61d7
     # for details.
diff --git a/nixos/modules/system/activation/switch-to-configuration-runit.pl b/nixos/modules/system/activation/switch-to-configuration-runit.pl
index 1b342951bbf4..6ff47a975084 100644
--- a/nixos/modules/system/activation/switch-to-configuration-runit.pl
+++ b/nixos/modules/system/activation/switch-to-configuration-runit.pl
@@ -190,3 +190,6 @@ if ( $totalActions == 0 ) {
         }
     }
 }
+
+print STDERR "activating the configuration...\n";
+system("$out/activate", "$out") == 0 or die "Failed to activate configuration";
