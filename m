From: "Elias Probst" <mail@eliasprobst.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] networkmanager: allow `iwd` as Wi-Fi backend
Date: Sun, 09 Dec 2018 23:04:46 +0000
Message-ID: <51803.patch.353a2b879a5e@nixpkgs.nixlore.dev>
In-Reply-To: <51803@nixpkgs.nixlore.dev>
References: <51803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51803/commits/353a2b879a5e6fe07002a681848e703d19007406
X-GitHub-Login: eliasp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../services/networking/networkmanager.nix    | 20 +++++++++++++++++--
 .../networking/network-manager/default.nix    |  1 +
 2 files changed, 19 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/networking/networkmanager.nix b/nixos/modules/services/networking/networkmanager.nix
index 2d76e0676b24..e45120ab7c0a 100644
--- a/nixos/modules/services/networking/networkmanager.nix
+++ b/nixos/modules/services/networking/networkmanager.nix
@@ -34,6 +34,8 @@ let
 
     [device]
     wifi.scan-rand-mac-address=${if cfg.wifi.scanRandMacAddress then "yes" else "no"}
+    ${optionalString (cfg.wifi.backend != null)
+      ''wifi.backend=${cfg.wifi.backend}''}
 
     ${cfg.extraConfig}
   '';
@@ -139,7 +141,7 @@ in {
       # Ugly hack for using the correct gnome3 packageSet
       basePackages = mkOption {
         type = types.attrsOf types.package;
-        default = { inherit networkmanager modemmanager wpa_supplicant
+        default = { inherit networkmanager modemmanager
                             networkmanager-openvpn networkmanager-vpnc
                             networkmanager-openconnect networkmanager-fortisslvpn
                             networkmanager-l2tp networkmanager-iodine; };
@@ -194,6 +196,12 @@ in {
       wifi = {
         macAddress = macAddressOpt;
 
+        backend = mkOption {
+          type = types.enum ["wpa_supplicant" "iwd"];
+          default = "wpa_supplicant";
+          description = "WiFi Backend to be used by NetworkManager";
+        };
+
         powersave = mkOption {
           type = types.nullOr types.bool;
           default = null;
@@ -400,6 +408,12 @@ in {
           networking.networkmanager.dns = "dnsmasq"
         '';
       }
+      { assertion = !config.networking.wireless.iwd.enable;
+        message = ''
+          Only one option to enable iwd is allowed: networking.wireless.iwd.enable
+          and networking.networkmanager.wifi.backend = "iwd" are mutually exclusive.
+        '';
+      }
     ];
 
     environment.etc = with cfg.basePackages; [
@@ -510,7 +524,9 @@ in {
     security.polkit.extraConfig = polkitConf;
 
     networking.networkmanager.packages =
-      mkIf cfg.enableStrongSwan [ pkgs.networkmanager_strongswan ];
+      optional (cfg.wifi.backend == "iwd") pkgs.iwd
+      ++ optional (cfg.wifi.backend == "wpa_supplicant") pkgs.wpa_supplicant
+      ++ optional cfg.enableStrongSwan pkgs.networkmanager_strongswan;
 
     services.dbus.packages =
       optional cfg.enableStrongSwan pkgs.strongswanNM ++ cfg.packages;
diff --git a/pkgs/tools/networking/network-manager/default.nix b/pkgs/tools/networking/network-manager/default.nix
index 7b06b521aaa8..c037125023b9 100644
--- a/pkgs/tools/networking/network-manager/default.nix
+++ b/pkgs/tools/networking/network-manager/default.nix
@@ -60,6 +60,7 @@ in stdenv.mkDerivation rec {
     "--with-session-tracking=systemd"
     "--with-modem-manager-1"
     "--with-nmtui"
+    "--with-iwd"
     "--disable-gtk-doc"
     "--with-libnm-glib" # legacy library, TODO: remove
     "--disable-tests"
