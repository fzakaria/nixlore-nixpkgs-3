From: "Stefan Lew" <admin@stefanlew.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/wpa_supplicant: don't restart for Wi-Fi Direct group interfaces
Date: Mon, 21 Dec 2026 00:25:07 +0000
Message-ID: <605273.patch.3142a6701c98@nixpkgs.nixlore.dev>
In-Reply-To: <605273@nixpkgs.nixlore.dev>
References: <605273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605273/commits/3142a6701c9836af210ef7a27a942a746139dc2c
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Fable 5.2)
(cherry picked from commit d91975d80ee28547ffa73120d1141abfc4b22e2b)
---
 .../services/networking/wpa_supplicant.nix    |  4 +-
 nixos/tests/wpa_supplicant.nix                | 45 +++++++++++++++++++
 2 files changed, 48 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/networking/wpa_supplicant.nix b/nixos/modules/services/networking/wpa_supplicant.nix
index 9f6e0af18515..ba5d422222e3 100644
--- a/nixos/modules/services/networking/wpa_supplicant.nix
+++ b/nixos/modules/services/networking/wpa_supplicant.nix
@@ -823,8 +823,10 @@ in
 
     # Restart wpa_supplicant when a wlan device appears or disappears. This is
     # only needed when an interface hasn't been specified by the user.
+    # Wi-Fi Direct group interfaces (p2p-*) are created by wpa_supplicant
+    # itself: a restart would tear down the group that is being formed.
     services.udev.extraRules = optionalString (cfg.interfaces == [ ]) ''
-      ACTION=="add|remove", SUBSYSTEM=="net", ENV{DEVTYPE}=="wlan", \
+      ACTION=="add|remove", SUBSYSTEM=="net", ENV{DEVTYPE}=="wlan", KERNEL!="p2p-*", \
       RUN+="${systemctl} try-restart wpa_supplicant.service"
     '';
   };
diff --git a/nixos/tests/wpa_supplicant.nix b/nixos/tests/wpa_supplicant.nix
index 1174466deff3..61c0630bf417 100644
--- a/nixos/tests/wpa_supplicant.nix
+++ b/nixos/tests/wpa_supplicant.nix
@@ -321,6 +321,51 @@ in
     '';
   };
 
+  # Test that the daemon is restarted for new wlan devices,
+  # but not for the Wi-Fi Direct group interfaces it creates itself
+  p2pGroupInterface = runTest {
+    name = "wpa_supplicant-p2p-group-interface";
+    inherit meta;
+
+    nodes.machine = {
+      # add a virtual wlan interface
+      boot.kernelModules = [ "mac80211_hwsim" ];
+
+      # runs the daemon without a fixed list of interfaces
+      networking.networkmanager.enable = true;
+      networking.wireless.enable = lib.mkOverride 0 true;
+
+      environment.systemPackages = [ pkgs.iw ];
+    };
+
+    testScript = ''
+      def main_pid():
+          return machine.succeed("systemctl show -P MainPID wpa_supplicant.service").strip()
+
+      machine.wait_for_unit("NetworkManager.service")
+      machine.wait_for_unit("wpa_supplicant.service")
+      machine.succeed("udevadm settle")
+      pid = main_pid()
+
+      with subtest("Daemon survives a Wi-Fi Direct group interface coming and going"):
+          machine.succeed(
+              "iw phy phy0 interface add p2p-wlan0-0 type managed",
+              "udevadm settle",
+              "iw dev p2p-wlan0-0 del",
+              "udevadm settle",
+          )
+          assert main_pid() == pid, "wpa_supplicant was restarted"
+
+      with subtest("Daemon is restarted when a wlan device appears"):
+          machine.succeed(
+              "iw phy phy0 interface add wlan9 type managed",
+              "udevadm settle",
+          )
+          machine.wait_for_unit("wpa_supplicant.service")
+          assert main_pid() != pid, "wpa_supplicant was not restarted"
+    '';
+  };
+
   # Test connecting to a SAE-only hotspot using SAE
   saeOnly = runConnectionTest "sae-only" {
     fallbackToWPA2 = false;
