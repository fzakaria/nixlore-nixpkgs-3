From: "VykosMolt" <270193506+VykosMolt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/supplicant: start LAN instances for wired interfaces
Date: Sat, 26 Dec 2026 16:12:57 +0000
Message-ID: <607689.patch.b854cf37cd21@nixpkgs.nixlore.dev>
In-Reply-To: <607689@nixpkgs.nixlore.dev>
References: <607689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607689/commits/b854cf37cd210b31e998a1f9be303d091a8a5972
X-GitHub-Login: VykosMolt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes: https://github.com/NixOS/nixpkgs/issues/559964
Assisted-by: Claude Code (Claude Fable 5.1, Claude Opus 5.6)
Co-Authored-By: Claude Opus 5.6 <noreply@anthropic.com>
---
 .../modules/services/networking/supplicant.nix  |  6 ++++--
 nixos/tests/all-tests.nix                       |  1 +
 nixos/tests/supplicant.nix                      | 17 +++++++++++++++++
 3 files changed, 22 insertions(+), 2 deletions(-)
 create mode 100644 nixos/tests/supplicant.nix

diff --git a/nixos/modules/services/networking/supplicant.nix b/nixos/modules/services/networking/supplicant.nix
index ee33a319e11a..2a89e4a71f69 100644
--- a/nixos/modules/services/networking/supplicant.nix
+++ b/nixos/modules/services/networking/supplicant.nix
@@ -63,7 +63,8 @@ let
     in
     {
       description = "Supplicant ${iface}${optionalString (iface == "WLAN" || iface == "LAN") " %I"}";
-      wantedBy = [ "multi-user.target" ] ++ deps;
+      # WLAN and LAN instances are started by the udev rules below.
+      wantedBy = optionals (iface != "WLAN" && iface != "LAN") ([ "multi-user.target" ] ++ deps);
       wants = [ "network.target" ];
       bindsTo = deps;
       after = deps;
@@ -271,7 +272,8 @@ in
             ACTION=="add", SUBSYSTEM=="net", ENV{DEVTYPE}=="wlan", TAG!="SUPPLICANT_ASSIGNED", TAG+="systemd", PROGRAM="/run/current-system/systemd/bin/systemd-escape -p %E{INTERFACE}", ENV{SYSTEMD_WANTS}+="supplicant-wlan@$result.service"
           ''}
           ${optionalString (hasAttr "LAN" cfg) ''
-            ACTION=="add", SUBSYSTEM=="net", ENV{DEVTYPE}=="lan", TAG!="SUPPLICANT_ASSIGNED", TAG+="systemd", PROGRAM="/run/current-system/systemd/bin/systemd-escape -p %E{INTERFACE}", ENV{SYSTEMD_WANTS}+="supplicant-lan@$result.service"
+            # Wired interfaces have no DEVTYPE; the device link excludes virtual ones.
+            ACTION=="add", SUBSYSTEM=="net", ATTR{type}=="1", ENV{DEVTYPE}=="", TEST=="device", TAG!="SUPPLICANT_ASSIGNED", TAG+="systemd", PROGRAM="/run/current-system/systemd/bin/systemd-escape -p %E{INTERFACE}", ENV{SYSTEMD_WANTS}+="supplicant-lan@$result.service"
           ''}
         '';
       })
diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 7b9f02e3bd4d..3ae475cd4b97 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -1780,6 +1780,7 @@ in
   sudo = runTest ./sudo.nix;
   sudo-rs = runTest ./sudo-rs.nix;
   sunshine = runTest ./sunshine.nix;
+  supplicant = runTest ./supplicant.nix;
   suricata = runTest ./suricata.nix;
   suwayomi-server = import ./suwayomi-server.nix {
     inherit lib runTest;
diff --git a/nixos/tests/supplicant.nix b/nixos/tests/supplicant.nix
new file mode 100644
index 000000000000..78a2d6acd32c
--- /dev/null
+++ b/nixos/tests/supplicant.nix
@@ -0,0 +1,17 @@
+{
+  name = "supplicant";
+  meta.maintainers = [ ];
+
+  nodes.machine = {
+    networking.supplicant.LAN = {
+      driver = "wired";
+      extraConf = "ap_scan=0";
+    };
+  };
+
+  testScript = ''
+    machine.wait_for_unit("multi-user.target")
+    machine.wait_for_unit("supplicant-lan@eth1.service")
+    machine.fail("test -e /etc/systemd/system/multi-user.target.wants/supplicant-lan@.service")
+  '';
+}
