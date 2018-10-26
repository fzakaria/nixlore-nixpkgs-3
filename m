From: "qolii" <qoli@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] Extend hostapd module to allow multiple APs. This will result in one systemd service file (and one instance of hostapd) for each AP.
Date: Fri, 26 Oct 2018 17:29:02 +0000
Message-ID: <49171.patch.326e26a397e4@nixpkgs.nixlore.dev>
In-Reply-To: <49171@nixpkgs.nixlore.dev>
References: <49171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49171/commits/326e26a397e4bc99336746312cc61a5a706dea41
X-GitHub-Login: qolii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/hostapd.nix | 257 ++++++++++--------
 1 file changed, 142 insertions(+), 115 deletions(-)

diff --git a/nixos/modules/services/networking/hostapd.nix b/nixos/modules/services/networking/hostapd.nix
index 54a5bed2563f..553ae6a94aad 100644
--- a/nixos/modules/services/networking/hostapd.nix
+++ b/nixos/modules/services/networking/hostapd.nix
@@ -3,6 +3,7 @@
 # TODO:
 #
 # asserts
+#   ensure interface name is set
 #   ensure that the nl80211 module is loaded/compiled in the kernel
 #   wpa_supplicant and hostapd on the same wireless interface doesn't make any sense
 
@@ -12,14 +13,12 @@ let
 
   cfg = config.services.hostapd;
 
-  escapedInterface = utils.escapeSystemdPath cfg.interface;
-
-  configFile = pkgs.writeText "hostapd.conf" ''
-    interface=${cfg.interface}
-    driver=${cfg.driver}
-    ssid=${cfg.ssid}
-    hw_mode=${cfg.hwMode}
-    channel=${toString cfg.channel}
+  generateConfigFile = AP: pkgs.writeText "hostapd-${AP.interface}.conf" ''
+    interface=${AP.interface}
+    driver=${AP.driver}
+    ssid=${AP.ssid}
+    hw_mode=${AP.hwMode}
+    channel=${toString AP.channel}
 
     # logging (debug level)
     logger_syslog=-1
@@ -28,17 +27,35 @@ let
     logger_stdout_level=2
 
     ctrl_interface=/run/hostapd
-    ctrl_interface_group=${cfg.group}
+    ctrl_interface_group=${AP.group}
 
-    ${optionalString cfg.wpa ''
+    ${optionalString AP.wpa ''
       wpa=2
-      wpa_passphrase=${cfg.wpaPassphrase}
+      wpa_passphrase=${AP.wpaPassphrase}
     ''}
-    ${optionalString cfg.noScan "noscan=1"}
 
-    ${cfg.extraConfig}
+    ${optionalString AP.noScan "noscan=1"}
+
+    ${AP.extraConfig}
   '' ;
 
+  generateUnit = AP: let
+    escapedInterfaceName = utils.escapeSystemdPath AP.interface;
+  in nameValuePair "hostapd-${escapedInterfaceName}" {
+    description = "hostapd wireless AP on ${AP.interface}";
+
+    path = [ pkgs.hostapd ];
+
+    after = [ "sys-subsystem-net-devices-${escapedInterfaceName}.device" "${escapedInterfaceName}-cfg.service" "network.target" ];
+    bindsTo = [ "sys-subsystem-net-devices-${escapedInterfaceName}.device" ];
+
+    serviceConfig = {
+      ExecStart = "${pkgs.hostapd}/bin/hostapd ${generateConfigFile AP}";
+      Restart = "always";
+    };
+  };
+
+
 in
 
 {
@@ -62,97 +79,120 @@ in
         '';
       };
 
-      interface = mkOption {
-        default = "";
-        example = "wlp2s0";
-        description = ''
-          The interfaces <command>hostapd</command> will use.
-        '';
-      };
-
-      noScan = mkOption {
-        default = false;
-        description = ''
-          Do not scan for overlapping BSSs in HT40+/- mode.
-          Caution: turning this on will violate regulatory requirements!
-        '';
-      };
-
-      driver = mkOption {
-        default = "nl80211";
-        example = "hostapd";
-        type = types.string;
-        description = ''
-          Which driver <command>hostapd</command> will use.
-          Most applications will probably use the default.
-        '';
-      };
-
-      ssid = mkOption {
-        default = "nixos";
-        example = "mySpecialSSID";
-        type = types.string;
-        description = "SSID to be used in IEEE 802.11 management frames.";
-      };
-
-      hwMode = mkOption {
-        default = "g";
-        type = types.enum [ "a" "b" "g" ];
-        description = ''
-          Operation mode.
-          (a = IEEE 802.11a, b = IEEE 802.11b, g = IEEE 802.11g).
-        '';
-      };
-
-      channel = mkOption {
-        default = 7;
-        example = 11;
-        type = types.int;
-        description = ''
-          Channel number (IEEE 802.11)
-          Please note that some drivers do not use this value from
-          <command>hostapd</command> and the channel will need to be configured
-          separately with <command>iwconfig</command>.
-        '';
-      };
-
-      group = mkOption {
-        default = "wheel";
-        example = "network";
-        type = types.string;
+      APs = mkOption {
+        default = [];
         description = ''
-          Members of this group can control <command>hostapd</command>.
+          A list of complete hostapd configurations (one per network interface/AP
+          you want to run).
         '';
-      };
 
-      wpa = mkOption {
-        default = true;
-        description = ''
-          Enable WPA (IEEE 802.11i/D3.0) to authenticate with the access point.
-        '';
-      };
-
-      wpaPassphrase = mkOption {
-        default = "my_sekret";
-        example = "any_64_char_string";
-        type = types.string;
-        description = ''
-          WPA-PSK (pre-shared-key) passphrase. Clients will need this
-          passphrase to associate with this access point.
-          Warning: This passphrase will get put into a world-readable file in
-          the Nix store!
-        '';
-      };
-
-      extraConfig = mkOption {
-        default = "";
-        example = ''
-          auth_algo=0
-          ieee80211n=1
-          ht_capab=[HT40-][SHORT-GI-40][DSSS_CCK-40]
-          '';
-        type = types.lines;
-        description = "Extra configuration options to put in hostapd.conf.";
+        type = with types; listOf (submodule {
+
+          options = {
+
+            interface = mkOption {
+              default = "";
+              example = "wlp2s0";
+              description = ''
+                The interfaces <command>hostapd</command> will use.
+              '';
+            };
+
+            noScan = mkOption {
+              default = false;
+              description = ''
+                Do not scan for overlapping BSSs in HT40+/- mode.
+                Caution: turning this on will violate regulatory requirements!
+              '';
+            };
+
+            bridge = mkOption {
+              default = null;
+              type = types.nullOr types.str;
+              example = "br0";
+              description = ''
+                The (optional) name of the bridge to add this AP to.
+              '';
+            };
+
+            driver = mkOption {
+              default = "nl80211";
+              example = "hostapd";
+              type = types.string;
+              description = ''
+                Which driver <command>hostapd</command> will use.
+                Most applications will probably use the default.
+              '';
+            };
+
+            ssid = mkOption {
+              default = "nixos";
+              example = "mySpecialSSID";
+              type = types.string;
+              description = "SSID to be used in IEEE 802.11 management frames.";
+            };
+
+            hwMode = mkOption {
+              default = "g";
+              type = types.enum [ "a" "b" "g" ];
+              description = ''
+                Operation mode.
+                (a = IEEE 802.11a, b = IEEE 802.11b, g = IEEE 802.11g).
+              '';
+            };
+
+            channel = mkOption {
+              default = 7;
+              example = 11;
+              type = types.int;
+              description = ''
+                Channel number (IEEE 802.11)
+                Please note that some drivers do not use this value from
+                <command>hostapd</command> and the channel will need to be configured
+                separately with <command>iwconfig</command>.
+              '';
+            };
+
+            group = mkOption {
+              default = "wheel";
+              example = "network";
+              type = types.string;
+              description = ''
+                Members of this group can control <command>hostapd</command>.
+              '';
+            };
+
+            wpa = mkOption {
+              default = true;
+              description = ''
+                Enable WPA (IEEE 802.11i/D3.0) to authenticate with the access point.
+              '';
+            };
+
+            wpaPassphrase = mkOption {
+              default = "my_sekret";
+              example = "any_64_char_string";
+              type = types.string;
+              description = ''
+                WPA-PSK (pre-shared-key) passphrase. Clients will need this
+                passphrase to associate with this access point.
+                Warning: This passphrase will get put into a world-readable file in
+                the Nix store!
+              '';
+            };
+
+            extraConfig = mkOption {
+              default = "";
+              example = ''
+                auth_algo=0
+                ieee80211n=1
+                ht_capab=[HT40-][SHORT-GI-40][DSSS_CCK-40]
+                '';
+              type = types.lines;
+              description = "Extra configuration options to put in hostapd.conf.";
+            };
+          };
+        });
       };
     };
   };
@@ -164,19 +204,6 @@ in
 
     environment.systemPackages =  [ pkgs.hostapd ];
 
-    systemd.services.hostapd =
-      { description = "hostapd wireless AP";
-
-        path = [ pkgs.hostapd ];
-        after = [ "sys-subsystem-net-devices-${escapedInterface}.device" ];
-        bindsTo = [ "sys-subsystem-net-devices-${escapedInterface}.device" ];
-        requiredBy = [ "network-link-${cfg.interface}.service" ];
-        wantedBy = [ "multi-user.target" ];
-
-        serviceConfig =
-          { ExecStart = "${pkgs.hostapd}/bin/hostapd ${configFile}";
-            Restart = "always";
-          };
-      };
+    systemd.services = listToAttrs (map generateUnit cfg.APs);
   };
 }
