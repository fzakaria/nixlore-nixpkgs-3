From: "Stefan Lew" <admin@stefanlew.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/networkmanager: let an unprivileged wpa_supplicant send it signals
Date: Sun, 20 Dec 2026 12:42:35 +0000
Message-ID: <605052.patch.10d6d934d83d@nixpkgs.nixlore.dev>
In-Reply-To: <605052@nixpkgs.nixlore.dev>
References: <605052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605052/commits/10d6d934d83ddbf84d8de3e7541cbec5c8e5455d
X-GitHub-Login: lew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Fable 5.2)
---
 .../services/networking/networkmanager.nix    | 19 +++++-
 nixos/tests/wpa_supplicant.nix                | 60 +++++++++++++++++++
 2 files changed, 78 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/networking/networkmanager.nix b/nixos/modules/services/networking/networkmanager.nix
index 0808a79cf445..b8c8227b52c5 100644
--- a/nixos/modules/services/networking/networkmanager.nix
+++ b/nixos/modules/services/networking/networkmanager.nix
@@ -141,6 +141,19 @@ let
   ]
   ++ cfg.plugins
   ++ pluginRuntimeDeps;
+
+  # NetworkManager's bus policy only lets root send it arbitrary messages,
+  # and the bus applies that to signals too. Without this, the signals
+  # of a wpa_supplicant running as an unprivileged user never arrive.
+  wpaSupplicantSignalPolicy = pkgs.writeTextDir "share/dbus-1/system.d/nm-wpa_supplicant.conf" ''
+    <!DOCTYPE busconfig PUBLIC "-//freedesktop//DTD D-BUS Bus Configuration 1.0//EN"
+     "http://www.freedesktop.org/standards/dbus/1.0/busconfig.dtd">
+    <busconfig>
+      <policy group="wpa_supplicant">
+        <allow send_destination="org.freedesktop.NetworkManager" send_type="signal"/>
+      </policy>
+    </busconfig>
+  '';
 in
 {
 
@@ -710,7 +723,11 @@ in
     security.polkit.enable = true;
     security.polkit.extraConfig = polkitConf;
 
-    services.dbus.packages = packages ++ pluginDbusDeps ++ optional (cfg.dns == "dnsmasq") pkgs.dnsmasq;
+    services.dbus.packages =
+      packages
+      ++ pluginDbusDeps
+      ++ optional (cfg.dns == "dnsmasq") pkgs.dnsmasq
+      ++ optional (!delegateWireless && !enableIwd) wpaSupplicantSignalPolicy;
 
     services.firewalld.packages = packages;
 
diff --git a/nixos/tests/wpa_supplicant.nix b/nixos/tests/wpa_supplicant.nix
index 1174466deff3..878569a1ea23 100644
--- a/nixos/tests/wpa_supplicant.nix
+++ b/nixos/tests/wpa_supplicant.nix
@@ -321,6 +321,66 @@ in
     '';
   };
 
+  # Test that NetworkManager learns about the Wi-Fi Direct peers found by the daemon
+  networkmanagerP2P = runTest {
+    name = "wpa_supplicant-networkmanager-p2p";
+    inherit meta;
+
+    nodes.machine = {
+      # add two virtual wlan interfaces
+      boot.kernelModules = [ "mac80211_hwsim" ];
+
+      # wlan0 is driven by NetworkManager through the daemon under test
+      networking.networkmanager = {
+        enable = true;
+        unmanaged = [ "wlan1" ];
+      };
+      networking.wireless.enable = lib.mkOverride 0 true;
+
+      # wlan1 is a Wi-Fi Direct peer, run by a second, standalone daemon
+      environment.etc."wpa_supplicant-peer.conf".text = ''
+        ctrl_interface=/run/wpa_supplicant-peer
+        device_name=nixos-test-peer
+        p2p_listen_reg_class=81
+        p2p_listen_channel=1
+      '';
+    };
+
+    testScript = ''
+      peer_cli = "wpa_cli -p /run/wpa_supplicant-peer -i wlan1"
+      nm_p2p = "org.freedesktop.NetworkManager.Device.WifiP2P"
+
+      with subtest("NetworkManager exposes a Wi-Fi Direct device"):
+          machine.wait_for_unit("NetworkManager.service")
+          path = machine.wait_until_succeeds(
+              "nmcli -g GENERAL.DBUS-PATH device show p2p-dev-wlan0 | grep Devices"
+          ).strip()
+
+      with subtest("A peer is listening"):
+          machine.succeed(
+              "wpa_supplicant -B -D nl80211 -i wlan1 -c /etc/wpa_supplicant-peer.conf",
+              "mkdir -p /run/wpa_supplicant/client",
+          )
+          machine.wait_until_succeeds(f"{peer_cli} ping | grep -q PONG")
+          machine.succeed(f"{peer_cli} p2p_listen")
+
+      with subtest("The daemon finds the peer"):
+          machine.succeed(
+              f"busctl call org.freedesktop.NetworkManager {path} {nm_p2p} StartFind 'a{{sv}}' 0"
+          )
+          machine.wait_until_succeeds(
+              "journalctl -u wpa_supplicant | grep -q 'P2P-DEVICE-FOUND.*nixos-test-peer'"
+          )
+
+      with subtest("NetworkManager lists the peer"):
+          machine.wait_until_succeeds(
+              f"busctl get-property org.freedesktop.NetworkManager {path} {nm_p2p} Peers"
+              " | grep -q '^ao [1-9]'",
+              timeout=60,
+          )
+    '';
+  };
+
   # Test connecting to a SAE-only hotspot using SAE
   saeOnly = runConnectionTest "sae-only" {
     fallbackToWPA2 = false;
