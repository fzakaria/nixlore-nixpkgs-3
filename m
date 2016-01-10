From: "Fabian Schmitthenner" <development@schmitthenner.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] networkmanager: declarative configuration
Date: Sun, 10 Jan 2016 20:33:57 +0000
Message-ID: <12307.patch.4320cfd9402d@nixpkgs.nixlore.dev>
In-Reply-To: <12307@nixpkgs.nixlore.dev>
References: <12307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12307/commits/4320cfd9402da2eb15c2cfdc67c2136365821266
X-GitHub-Login: fkz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networkmanager-connections/default.nix    | 74 +++++++++++++++++++
 .../networkmanager-connections/wifi.nix       | 56 ++++++++++++++
 .../services/networking/networkmanager.nix    | 30 ++++----
 3 files changed, 143 insertions(+), 17 deletions(-)
 create mode 100644 nixos/modules/services/networking/networkmanager-connections/default.nix
 create mode 100644 nixos/modules/services/networking/networkmanager-connections/wifi.nix

diff --git a/nixos/modules/services/networking/networkmanager-connections/default.nix b/nixos/modules/services/networking/networkmanager-connections/default.nix
new file mode 100644
index 000000000000..cd61657064e8
--- /dev/null
+++ b/nixos/modules/services/networking/networkmanager-connections/default.nix
@@ -0,0 +1,74 @@
+{config, pkgs, lib, ...}: with lib; {
+  imports = [ ./wifi.nix ../../../misc/assertions.nix ];
+
+  options = {
+    configfile = mkOption {
+      type = types.path;
+      example = ''
+        writeText '''
+          [connection]
+          type=wifi
+          id=${ssid}
+
+          [wifi]
+          ssid=SSID_NAME
+
+          [wifi-security]
+          key-mgmt=wpa-psk
+          psk=PSK
+        '''
+      '';
+      description = ''
+        A path to a file with the configuration of a network connection
+        which will be copied to /etc/NetworkManager/system-connections/__<id>
+      '';
+      internal = true;
+    };
+
+    id = mkOption {
+      type = types.str;
+      description = ''
+        the identifier of this connection. This is also used as file path
+      '';
+    };
+
+    type = mkOption {
+      type = types.str;
+      example = "wifi";
+      default = "wifi";
+      description = "the type of the connection";
+    };
+
+    sections = mkOption {
+      type = types.nullOr (types.attrsOf (types.either types.path types.str));
+      description = ''
+        A set of sections in the configfile
+        '';
+    };
+  };
+
+  config = {
+    configfile = let convert = name: content:
+        let path = if types.path.check content then content else pkgs.writeText name content;
+        in [ name path ];
+      in mkIf (config.sections != null) (pkgs.runCommand config.id {
+      cf = concatStringsSep " " (concatLists (mapAttrsToList convert config.sections));
+    } ''
+      echo -n "" > $out
+      isHeader=1
+      echo "$cf" 1>&2
+      for val in $cf; do
+        if [ $isHeader -eq 1 ]; then
+          echo "[$val]" >> $out
+        else
+          cat $val >> $out
+        fi
+        isHeader=$((1-isHeader))
+      done
+    '');
+    sections.connection = ''
+      type=${config.type}
+      id=${config.id}
+    '';
+  };
+}
\ No newline at end of file
diff --git a/nixos/modules/services/networking/networkmanager-connections/wifi.nix b/nixos/modules/services/networking/networkmanager-connections/wifi.nix
new file mode 100644
index 000000000000..21af6b705237
--- /dev/null
+++ b/nixos/modules/services/networking/networkmanager-connections/wifi.nix
@@ -0,0 +1,56 @@
+{ pkgs, lib, config, ... }: with lib; {
+  options = {
+    password = mkOption {
+      type = types.nullOr types.str;
+      description = ''
+        The WPA2 password of the connection.
+        Note, that if you use this option, the password will be world-readable (because it's saved in the nix store)!
+        See also userPassword as an alternative
+      '';
+    };
+    userPassword = mkOption {
+      type = types.bool;
+      default = true;
+      example = false;
+      description = ''
+        Set this to true if the password should not be stored in the nix store but
+        instead be asked from the user the first time it's used.
+        It might then be possible to store it in the user's keyring.
+        This way, the password won't be world-readable as is the case when you use password.
+      '';
+    };
+    ssid = mkOption {
+      type = types.str;
+      description = "the SSID";
+    };
+  };
+
+  config = {
+    assertions = [
+      { assertion = !config.userPassword || !config.password;
+        message = "If the password is stored in the user keyring, it can't be specified here"; }
+    ];
+    warnings = [ "this isn't implemented fully yet" ];
+
+    id = mkDefault config.ssid;
+
+    userPassword = mkIf (config.password != null) false;
+
+    sections = {
+      wifi = ''
+        ssid=${config.ssid}
+      '';
+
+      wifi-security = mkMerge [
+        (mkIf (config.password != null) (pkgs.runCommand config.id { inherit (config) ssid password; } ''
+          echo key-mgmt=wpa-psk > $out
+          ${pkgs.wpa_supplicant}/bin/wpa_passphrase $ssid $password | sed -e 's/\s//' | grep ^psk >> $out
+        ''))
+        (mkIf config.userPassword ''
+          key-mgmt=wpa-psk
+          psk-flags=1
+        '')
+      ];
+    };
+  };
+}
\ No newline at end of file
diff --git a/nixos/modules/services/networking/networkmanager.nix b/nixos/modules/services/networking/networkmanager.nix
index fbc8b970092f..8e98b95a2d46 100644
--- a/nixos/modules/services/networking/networkmanager.nix
+++ b/nixos/modules/services/networking/networkmanager.nix
@@ -75,23 +75,11 @@ let
     ${coreutils}/bin/rm -f $tmp $tmp.ns
   '';
 
-  createWifi = ssid: opt: {
+  createWifi = name: opt: opt.handle-assertions "the network config '${name}'" {
     # TODO(akavel): find out how to make sure that user's custom/changed files won't be overridden by those below?
-    target = "NetworkManager/system-connections/__${ssid}";
+    target = "NetworkManager/system-connections/__${opt.id or name}";
     mode = "0400";
-    text = ''
-      [connection]
-      type=wifi
-      id=${ssid}
-
-      [wifi]
-      ssid=${ssid}
-
-      [wifi-security]
-      ${optionalString (opt.psk != null) ''
-      key-mgmt=wpa-psk
-      psk=${opt.psk}''}
-    '';
+    source = opt.configfile;
   };
 
   dispatcherTypesSubdirMap = {
@@ -178,7 +166,7 @@ in {
             };
 
             type = mkOption {
-              type = types.enum (attrNames dispatcherTypesSubdirMap); 
+              type = types.enum (attrNames dispatcherTypesSubdirMap);
               default = "basic";
               description = ''
                 Dispatcher hook type. Only basic hooks are currently available.
@@ -191,6 +179,14 @@ in {
           A list of scripts which will be executed in response to  network  events.
         '';
       };
+
+      networks = mkOption {
+        type = types.attrsOf (types.submodule { imports = [ ./networkmanager-connections ]; _module.args = { inherit pkgs; }; });
+        default = {};
+        description = ''
+          set of network configurations
+        '';
+      };
     };
   };
 
@@ -232,7 +228,7 @@ in {
            { source = overrideNameserversScript;
              target = "NetworkManager/dispatcher.d/02overridedns";
            }
-      ++ mapAttrsToList createWifi config.networking.wireless.networks
+      ++ mapAttrsToList createWifi cfg.networks
       ++ lib.imap (i: s: {
         text = s.source;
         target = "NetworkManager/dispatcher.d/${dispatcherTypesSubdirMap.${s.type}}03userscript${lib.fixedWidthNumber 4 i}";
