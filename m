From: "VykosMolt" <270193506+VykosMolt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/supplicant: start existing interfaces after a rebuild
Date: Sat, 26 Dec 2026 16:12:57 +0000
Message-ID: <607688.patch.f35a844c2a2e@nixpkgs.nixlore.dev>
In-Reply-To: <607688@nixpkgs.nixlore.dev>
References: <607688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607688/commits/f35a844c2a2ef095ec9ac4aa8a5b1abfefdff44b
X-GitHub-Login: VykosMolt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.6)
Co-Authored-By: Claude Opus 5.6 <noreply@anthropic.com>
---
 .../modules/services/networking/supplicant.nix | 18 +++++++++++++++++-
 nixos/tests/supplicant.nix                     |  9 +++++++++
 2 files changed, 26 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/networking/supplicant.nix b/nixos/modules/services/networking/supplicant.nix
index 2a89e4a71f69..bc25afc1f12e 100644
--- a/nixos/modules/services/networking/supplicant.nix
+++ b/nixos/modules/services/networking/supplicant.nix
@@ -248,7 +248,23 @@ in
 
     services.dbus.packages = [ pkgs.wpa_supplicant ];
 
-    systemd.services = mapAttrs' (n: v: nameValuePair (serviceName n) (supplicantService n v)) cfg;
+    systemd.services =
+      mapAttrs' (n: v: nameValuePair (serviceName n) (supplicantService n v)) cfg
+      // optionalAttrs (cfg ? WLAN || cfg ? LAN) {
+        # udev only says "add" when an interface appears. Say it again after a
+        # rebuild, or the ones that are already up wait for a reboot.
+        supplicant-udev-trigger = {
+          description = "Supplicant trigger for existing interfaces";
+          wantedBy = [ "multi-user.target" ];
+          after = [ "systemd-udevd.service" ];
+          restartTriggers = attrNames cfg;
+          serviceConfig = {
+            Type = "oneshot";
+            RemainAfterExit = true;
+            ExecStart = "${config.systemd.package}/bin/udevadm trigger --action=add --subsystem-match=net --attr-match=type=1";
+          };
+        };
+      };
 
     services.udev.packages = [
       (pkgs.writeTextFile {
diff --git a/nixos/tests/supplicant.nix b/nixos/tests/supplicant.nix
index 78a2d6acd32c..5e6457389516 100644
--- a/nixos/tests/supplicant.nix
+++ b/nixos/tests/supplicant.nix
@@ -1,8 +1,10 @@
+{ lib, ... }:
 {
   name = "supplicant";
   meta.maintainers = [ ];
 
   nodes.machine = {
+    specialisation.off.configuration.networking.supplicant = lib.mkForce { };
     networking.supplicant.LAN = {
       driver = "wired";
       extraConf = "ap_scan=0";
@@ -12,6 +14,13 @@
   testScript = ''
     machine.wait_for_unit("multi-user.target")
     machine.wait_for_unit("supplicant-lan@eth1.service")
+
+    # Turning it on again has to reach eth1, which was there the whole time.
+    machine.succeed("/run/booted-system/specialisation/off/bin/switch-to-configuration test")
+    machine.fail("systemctl is-active supplicant-lan@eth1.service")
+    machine.succeed("/run/booted-system/bin/switch-to-configuration test")
+    machine.wait_until_succeeds("systemctl is-active supplicant-lan@eth1.service", timeout=60)
+
     machine.fail("test -e /etc/systemd/system/multi-user.target.wants/supplicant-lan@.service")
   '';
 }
