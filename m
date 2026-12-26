From: "VykosMolt" <270193506+VykosMolt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/supplicant: stop the catch-all instance of a named interface
Date: Sat, 26 Dec 2026 16:12:58 +0000
Message-ID: <607689.patch.2124e54a09f4@nixpkgs.nixlore.dev>
In-Reply-To: <607689@nixpkgs.nixlore.dev>
References: <607689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607689/commits/2124e54a09f4b343ffb607b5e7cde020c199ba0f
X-GitHub-Login: VykosMolt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.6)
Co-Authored-By: Claude Opus 5.6 <noreply@anthropic.com>
---
 nixos/modules/services/networking/supplicant.nix | 11 ++++++++++-
 nixos/tests/supplicant.nix                       |  6 ++++++
 2 files changed, 16 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/networking/supplicant.nix b/nixos/modules/services/networking/supplicant.nix
index 2a89e4a71f69..345ccef7c969 100644
--- a/nixos/modules/services/networking/supplicant.nix
+++ b/nixos/modules/services/networking/supplicant.nix
@@ -43,6 +43,14 @@ let
         )
         ++ optional (suppl.bridge != "") (subsystemDevice suppl.bridge);
 
+      # Before a rebuild, a named interface may have belonged to WLAN or LAN.
+      catchAll = optionals (iface != "WLAN" && iface != "LAN" && iface != "DBUS") (
+        concatMap (i: [
+          "supplicant-wlan@${utils.escapeSystemdPath i}.service"
+          "supplicant-lan@${utils.escapeSystemdPath i}.service"
+        ]) (splitString " " iface)
+      );
+
       ifaceArg = concatStringsSep " -N " (map (i: "-i${i}") (splitString " " iface));
       driverArg = optionalString (suppl.driver != null) "-D${suppl.driver}";
       bridgeArg = optionalString (suppl.bridge != "") "-b${suppl.bridge}";
@@ -67,7 +75,8 @@ let
       wantedBy = optionals (iface != "WLAN" && iface != "LAN") ([ "multi-user.target" ] ++ deps);
       wants = [ "network.target" ];
       bindsTo = deps;
-      after = deps;
+      conflicts = catchAll;
+      after = deps ++ catchAll;
       before = [ "network.target" ];
 
       path = [ pkgs.coreutils ];
diff --git a/nixos/tests/supplicant.nix b/nixos/tests/supplicant.nix
index 78a2d6acd32c..be28f91f0298 100644
--- a/nixos/tests/supplicant.nix
+++ b/nixos/tests/supplicant.nix
@@ -7,11 +7,17 @@
       driver = "wired";
       extraConf = "ap_scan=0";
     };
+    specialisation.named.configuration.networking.supplicant.eth1.driver = "wired";
   };
 
   testScript = ''
     machine.wait_for_unit("multi-user.target")
     machine.wait_for_unit("supplicant-lan@eth1.service")
     machine.fail("test -e /etc/systemd/system/multi-user.target.wants/supplicant-lan@.service")
+
+    # eth1 gets its own config, so the LAN instance has to let go of it.
+    machine.succeed("/run/booted-system/specialisation/named/bin/switch-to-configuration test")
+    machine.wait_for_unit("supplicant-eth1.service")
+    machine.fail("systemctl is-active supplicant-lan@eth1.service")
   '';
 }
