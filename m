From: "Matthew Bauer" <mjbauer95@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/8] nixos/all-udev-rules: move modules into enableAllUdevRules
Date: Fri, 20 Sep 2019 21:22:16 +0000
Message-ID: <69168.patch.5855e7422ea4@nixpkgs.nixlore.dev>
In-Reply-To: <69168@nixpkgs.nixlore.dev>
References: <69168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69168/commits/5855e7422ea419df75de9dceff2704fd4719828d
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These options can now be merged into one big udev rules module.
---
 nixos/modules/hardware/all-udev-rules.nix     | 30 +++++++--
 .../udev-rules/android-udev-rules.nix         | 29 ---------
 nixos/modules/hardware/udev-rules/android.nix | 25 ++++++++
 .../hardware/udev-rules/digitalbitbox.nix     | 26 --------
 nixos/modules/hardware/udev-rules/ledger.nix  | 57 +++++++----------
 .../modules/hardware/udev-rules/logitech.nix  | 50 ++++-----------
 .../modules/hardware/udev-rules/nitrokey.nix  | 64 ++++---------------
 nixos/modules/hardware/udev-rules/onlykey.nix | 38 -----------
 .../modules/hardware/udev-rules/usb-wwan.nix  | 26 --------
 nixos/modules/module-list.nix                 |  6 --
 .../programs/digitalbitbox/default.nix        |  2 +-
 nixos/modules/programs/digitalbitbox/doc.xml  |  2 +-
 nixos/modules/rename.nix                      | 10 +++
 13 files changed, 107 insertions(+), 258 deletions(-)
 delete mode 100644 nixos/modules/hardware/udev-rules/android-udev-rules.nix
 create mode 100644 nixos/modules/hardware/udev-rules/android.nix
 delete mode 100644 nixos/modules/hardware/udev-rules/digitalbitbox.nix
 delete mode 100644 nixos/modules/hardware/udev-rules/onlykey.nix
 delete mode 100644 nixos/modules/hardware/udev-rules/usb-wwan.nix

diff --git a/nixos/modules/hardware/all-udev-rules.nix b/nixos/modules/hardware/all-udev-rules.nix
index 821807738560..4af8b1c83190 100644
--- a/nixos/modules/hardware/all-udev-rules.nix
+++ b/nixos/modules/hardware/all-udev-rules.nix
@@ -3,7 +3,10 @@
 with lib;
 
 let
-  android-udev-rules = pkgs.callPackage ./udev-rules/android-udev-rules.nix {};
+  android-udev-rules = pkgs.callPackage ./udev-rules/android.nix {};
+  ledger-udev-rules = pkgs.callPackage ./udev-rules/ledger.nix {};
+  logitech-udev-rules = pkgs.callPackage ./udev-rules/logitech.nix {};
+  nitrokey-udev-rules = pkgs.callPackage ./udev-rules/nitrokey.nix {};
 
 in {
 
@@ -25,11 +28,24 @@ in {
   ###### implementation
 
   config = mkIf config.hardware.enableAllUdevRules {
-    hardware.digitalbitbox.enable = true;
-    hardware.ledger.enable = true;
-    hardware.logitech.enable = true;
-    hardware.nitrokey.enable = true;
-    hardware.onlykey.enable = true;
-    hardware.usbWwan.enable = true;
+    services.udev.extraRules = ''
+      # digitalbitbox
+      SUBSYSTEM=="usb", TAG+="uaccess", TAG+="udev-acl", SYMLINK+="dbb%n", ATTRS{idVendor}=="03eb", ATTRS{idProduct}=="2402"
+      KERNEL=="hidraw*", SUBSYSTEM=="hidraw", ATTRS{idVendor}=="03eb", ATTRS{idProduct}=="2402", TAG+="uaccess", TAG+="udev-acl", SYMLINK+="dbbf%n"
+
+      # onlykey
+      ATTRS{idVendor}=="1d50", ATTRS{idProduct}=="60fc", ENV{ID_MM_DEVICE_IGNORE}="1"
+      ATTRS{idVendor}=="1d50", ATTRS{idProduct}=="60fc", ENV{MTP_NO_PROBE}="1"
+      SUBSYSTEMS=="usb", ATTRS{idVendor}=="1d50", ATTRS{idProduct}=="60fc", MODE:="0666"
+      KERNEL=="ttyACM*", ATTRS{idVendor}=="1d50", ATTRS{idProduct}=="60fc", MODE:="0666"
+    '';
+
+    services.udev.packages = [
+      android-udev-rules
+      ledger-udev-rules
+      logitech-udev-rules
+      nitrokey-udev-rules
+      pkgs.usb-modeswitch-data
+    ];
   };
 }
diff --git a/nixos/modules/hardware/udev-rules/android-udev-rules.nix b/nixos/modules/hardware/udev-rules/android-udev-rules.nix
deleted file mode 100644
index aed0ed374a78..000000000000
--- a/nixos/modules/hardware/udev-rules/android-udev-rules.nix
+++ /dev/null
@@ -1,29 +0,0 @@
-{ stdenv, fetchFromGitHub }:
-
-## Usage
-# In NixOS, simply add this package to services.udev.packages:
-#   services.udev.packages = [ pkgs.android-udev-rules ];
-
-stdenv.mkDerivation rec {
-  pname = "android-udev-rules";
-  version = "20190315";
-
-  src = fetchFromGitHub {
-    owner = "M0Rf30";
-    repo = "android-udev-rules";
-    rev = version;
-    sha256 = "1w8zkww3cj6yzcsfzwvj1gkf4dfflhp1vd9fixnmlbm43kwkqrdr";
-  };
-
-  installPhase = ''
-    install -D 51-android.rules $out/lib/udev/rules.d/51-android.rules
-  '';
-
-  meta = with stdenv.lib; {
-    homepage = https://github.com/M0Rf30/android-udev-rules;
-    description = "Android udev rules list aimed to be the most comprehensive on the net";
-    platforms = platforms.linux;
-    license = licenses.gpl3;
-    maintainers = with maintainers; [ abbradar ];
-  };
-}
diff --git a/nixos/modules/hardware/udev-rules/android.nix b/nixos/modules/hardware/udev-rules/android.nix
new file mode 100644
index 000000000000..3c79ce54ad0c
--- /dev/null
+++ b/nixos/modules/hardware/udev-rules/android.nix
@@ -0,0 +1,25 @@
+{ stdenv, fetchFromGitHub }:
+
+stdenv.mkDerivation rec {
+  pname = "android-udev-rules";
+  version = "20190315";
+
+  src = fetchFromGitHub {
+    owner = "M0Rf30";
+    repo = "android-udev-rules";
+    rev = version;
+    sha256 = "1w8zkww3cj6yzcsfzwvj1gkf4dfflhp1vd9fixnmlbm43kwkqrdr";
+  };
+
+  installPhase = ''
+    install -D 51-android.rules $out/lib/udev/rules.d/51-android.rules
+  '';
+
+  meta = with stdenv.lib; {
+    homepage = https://github.com/M0Rf30/android-udev-rules;
+    description = "Android udev rules list aimed to be the most comprehensive on the net";
+    platforms = platforms.linux;
+    license = licenses.gpl3;
+    maintainers = with maintainers; [ abbradar ];
+  };
+}
diff --git a/nixos/modules/hardware/udev-rules/digitalbitbox.nix b/nixos/modules/hardware/udev-rules/digitalbitbox.nix
deleted file mode 100644
index 418dd3d7c4fd..000000000000
--- a/nixos/modules/hardware/udev-rules/digitalbitbox.nix
+++ /dev/null
@@ -1,26 +0,0 @@
-{ config, lib, pkgs, ... }:
-
-with lib;
-
-let
-  cfg = config.hardware.digitalbitbox;
-in
-
-{
-  options.hardware.digitalbitbox = {
-    enable = mkOption {
-      type = types.bool;
-      default = false;
-      description = ''
-        Enables udev rules for Digital Bitbox devices.
-      '';
-    };
-  };
-
-  config = mkIf cfg.enable {
-    services.udev.extraRules = ''
-      SUBSYSTEM=="usb", TAG+="uaccess", TAG+="udev-acl", SYMLINK+="dbb%n", ATTRS{idVendor}=="03eb", ATTRS{idProduct}=="2402"
-      KERNEL=="hidraw*", SUBSYSTEM=="hidraw", ATTRS{idVendor}=="03eb", ATTRS{idProduct}=="2402", TAG+="uaccess", TAG+="udev-acl", SYMLINK+="dbbf%n"
-    '';
-  };
-}
diff --git a/nixos/modules/hardware/udev-rules/ledger.nix b/nixos/modules/hardware/udev-rules/ledger.nix
index bb72ec742fb5..96c60f6ea56e 100644
--- a/nixos/modules/hardware/udev-rules/ledger.nix
+++ b/nixos/modules/hardware/udev-rules/ledger.nix
@@ -1,42 +1,29 @@
-{ config, lib, pkgs, ... }:
+{ stdenv, fetchFromGitHub }:
 
-with lib;
+stdenv.mkDerivation {
+  pname = "ledger-udev-rules";
+  version = "unstable-2019-02-13";
 
-let
-  cfg = config.hardware.ledger;
-
-  ledger-rules = pkgs.stdenv.mkDerivation {
-    pname = "ledger-udev-rules";
-    version = "unstable-2019-02-13";
-
-    src = pkgs.fetchFromGitHub {
-      owner = "LedgerHQ";
-      repo = "udev-rules";
-      rev = "20cc1651eb551c4855aaa56628c77eaeb3031c22";
-      sha256 = "0riydkc4in10pv4qlrvbg3w78qsvxly5caa3zwyqcmsm5fmprqky";
-    };
-
-    dontBuild = true;
-    dontConfigure = true;
-
-    installPhase = ''
-      mkdir -p $out/lib/udev/rules.d
-      cp 20-hw1.rules $out/lib/udev/rules.d/20-ledger.rules
-    '';
-
-    meta = with pkgs.stdenv.lib; {
-      description = "udev rules for Ledger devices";
-      license = licenses.asl20;
-      maintainers = with maintainers; [ asymmetric ];
-      platforms = platforms.linux;
-      homepage = https://github.com/LedgerHQ/udev-rules;
-    };
+  src = fetchFromGitHub {
+    owner = "LedgerHQ";
+    repo = "udev-rules";
+    rev = "20cc1651eb551c4855aaa56628c77eaeb3031c22";
+    sha256 = "0riydkc4in10pv4qlrvbg3w78qsvxly5caa3zwyqcmsm5fmprqky";
   };
 
-in {
-  options.hardware.ledger.enable = mkEnableOption "udev rules for Ledger devices";
+  dontBuild = true;
+  dontConfigure = true;
+
+  installPhase = ''
+    mkdir -p $out/lib/udev/rules.d
+    cp 20-hw1.rules $out/lib/udev/rules.d/20-ledger.rules
+  '';
 
-  config = mkIf cfg.enable {
-    services.udev.packages = [ ledger-rules ];
+  meta = with stdenv.lib; {
+    description = "udev rules for Ledger devices";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ asymmetric ];
+    platforms = platforms.linux;
+    homepage = https://github.com/LedgerHQ/udev-rules;
   };
 }
diff --git a/nixos/modules/hardware/udev-rules/logitech.nix b/nixos/modules/hardware/udev-rules/logitech.nix
index bb2b1b83e551..369f412fbfc5 100644
--- a/nixos/modules/hardware/udev-rules/logitech.nix
+++ b/nixos/modules/hardware/udev-rules/logitech.nix
@@ -1,43 +1,19 @@
-{ config, lib, pkgs, ... }:
+{ stdenv, solaar }:
 
-with lib;
+# ltunifi and solaar both provide udev rules but solaar's rules are more
+# up-to-date so we simply use that instead of having to maintain our own rules
 
-let
-  cfg = config.hardware.logitech;
+stdenv.mkDerivation {
+  pname = "logitech-udev-rules";
+  inherit (solaar) version;
 
-  logitech-rules = pkgs.stdenv.mkDerivation {
-    pname = "logitech-udev-rules";
-    inherit (pkgs.solaar) version;
+  buildCommand = ''
+    install -Dm644 -t $out/etc/udev/rules.d ${solaar.src}/rules.d/*.rules
+  '';
 
-    buildCommand = ''
-      install -Dm644 -t $out/etc/udev/rules.d ${pkgs.solaar.src}/rules.d/*.rules
-    '';
-
-    meta = with pkgs.stdenv.lib; {
-      description = "udev rules for Logitech devices";
-      inherit (pkgs.solaar.meta) homepage license platforms;
-      maintainers = with maintainers; [ peterhoeg ];
-    };
-  };
-
-in {
-  options.hardware.logitech = {
-    enable = mkEnableOption "Logitech Devices";
-
-    enableGraphical = mkOption {
-      type = types.bool;
-      default = false;
-      description = "Enable graphical support applications.";
-    };
-  };
-
-  config = lib.mkIf cfg.enable {
-    environment.systemPackages = [
-      pkgs.ltunify
-    ] ++ lib.optional cfg.enableGraphical pkgs.solaar;
-
-    # ltunifi and solaar both provide udev rules but the most up-to-date have been split
-    # out into a dedicated derivation
-    services.udev.packages = [ logitech-rules ];
+  meta = with stdenv.lib; {
+    description = "udev rules for Logitech devices";
+    inherit (solaar.meta) homepage license platforms;
+    maintainers = with maintainers; [ peterhoeg ];
   };
 }
diff --git a/nixos/modules/hardware/udev-rules/nitrokey.nix b/nixos/modules/hardware/udev-rules/nitrokey.nix
index ec6a34a29ee5..7fc1ee3cf189 100644
--- a/nixos/modules/hardware/udev-rules/nitrokey.nix
+++ b/nixos/modules/hardware/udev-rules/nitrokey.nix
@@ -1,59 +1,19 @@
-{ config, lib, pkgs, ... }:
+{ stdenv, nitrokey-app }:
 
-with lib;
+stdenv.mkDerivation {
+  name = "nitrokey-udev-rules-${stdenv.lib.getVersion nitrokey-app}";
 
-let
+  inherit (nitrokey-app) src;
 
-  cfg = config.hardware.nitrokey;
+  dontBuild = true;
 
-  nitrokey-rules = pkgs.stdenv.mkDerivation {
-    name = "nitrokey-udev-rules-${pkgs.stdenv.lib.getVersion pkgs.nitrokey-app}";
+  installPhase = ''
+    mkdir -p $out/etc/udev/rules.d
+    cp libnitrokey/data/41-nitrokey.rules $out/etc/udev/rules.d
+  '';
 
-    inherit (pkgs.nitrokey-app) src;
-
-    dontBuild = true;
-
-    patchPhase = ''
-      substituteInPlace libnitrokey/data/41-nitrokey.rules --replace plugdev "${cfg.group}"
-    '';
-
-    installPhase = ''
-      mkdir -p $out/etc/udev/rules.d
-      cp libnitrokey/data/41-nitrokey.rules $out/etc/udev/rules.d
-    '';
-
-    meta = {
-      description = "udev rules for Nitrokeys";
-      inherit (pkgs.nitrokey-app.meta) homepage license maintainers;
-    };
-  };
-
-in
-
-{
-  options.hardware.nitrokey = {
-    enable = mkOption {
-      type = types.bool;
-      default = false;
-      description = ''
-        Enables udev rules for Nitrokey devices. By default grants access
-        to users in the "nitrokey" group. You may want to install the
-        nitrokey-app package, depending on your device and needs.
-      '';
-    };
-
-    group = mkOption {
-      type = types.str;
-      default = "nitrokey";
-      example = "wheel";
-      description = ''
-        Grant access to Nitrokey devices to users in this group.
-      '';
-    };
-  };
-
-  config = mkIf cfg.enable {
-    services.udev.packages = [ nitrokey-rules ];
-    users.groups.${cfg.group} = {};
+  meta = {
+    description = "udev rules for Nitrokeys";
+    inherit (nitrokey-app.meta) homepage license maintainers;
   };
 }
diff --git a/nixos/modules/hardware/udev-rules/onlykey.nix b/nixos/modules/hardware/udev-rules/onlykey.nix
deleted file mode 100644
index 837d9f8c8052..000000000000
--- a/nixos/modules/hardware/udev-rules/onlykey.nix
+++ /dev/null
@@ -1,38 +0,0 @@
-{ config, lib, ... }:
-
-with lib;
-
-{
-
-  ####### interface
-
-  options = {
-
-    hardware.onlykey = {
-      enable = mkOption {
-        type = types.bool;
-        default = false;
-        description = ''
-          Enable OnlyKey device (https://crp.to/p/) support.
-        '';
-      };
-    };
-
-  };
-
-  ## As per OnlyKey's documentation piece (hhttps://docs.google.com/document/d/1Go_Rs218fKUx-j_JKhddbSVTqY6P0vQO831t2MKCJC8),
-  ## it is important to add udev rule for OnlyKey for it to work on Linux
-
-  ####### implementation
-
-  config = mkIf config.hardware.onlykey.enable {
-    services.udev.extraRules = ''
-      ATTRS{idVendor}=="16c0", ATTRS{idProduct}=="04[789B]?", ENV{ID_MM_DEVICE_IGNORE}="1"
-      ATTRS{idVendor}=="16c0", ATTRS{idProduct}=="04[789A]?", ENV{MTP_NO_PROBE}="1"
-      SUBSYSTEMS=="usb", ATTRS{idVendor}=="16c0", ATTRS{idProduct}=="04[789ABCD]?", GROUP+="plugdev"
-      KERNEL=="ttyACM*", ATTRS{idVendor}=="16c0", ATTRS{idProduct}=="04[789B]?", GROUP+="plugdev"
-    '';
-  };
-
-
-}
diff --git a/nixos/modules/hardware/udev-rules/usb-wwan.nix b/nixos/modules/hardware/udev-rules/usb-wwan.nix
deleted file mode 100644
index 2d20421586a7..000000000000
--- a/nixos/modules/hardware/udev-rules/usb-wwan.nix
+++ /dev/null
@@ -1,26 +0,0 @@
-{ config, lib, pkgs, ... }:
-
-with lib;
-
-{
-  ###### interface
-
-  options = {
-
-    hardware.usbWwan = {
-      enable = mkOption {
-        type = types.bool;
-        default = false;
-        description = ''
-          Enable this option to support USB WWAN adapters.
-        '';
-      };
-    };
-  };
-
-  ###### implementation
-
-  config = mkIf config.hardware.usbWwan.enable {
-    services.udev.packages = with pkgs; [ usb-modeswitch-data ];
-  };
-}
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index c8a430d451f6..5931b7f05c7d 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -58,14 +58,8 @@
   ./hardware/udev-rules/acpilight.nix
   ./hardware/udev-rules/bladeRF.nix
   ./hardware/udev-rules/brightnessctl.nix
-  ./hardware/udev-rules/digitalbitbox.nix
-  ./hardware/udev-rules/ledger.nix
-  ./hardware/udev-rules/logitech.nix
-  ./hardware/udev-rules/nitrokey.nix
-  ./hardware/udev-rules/onlykey.nix
   ./hardware/udev-rules/pcmcia.nix
   ./hardware/udev-rules/steam-hardware.nix
-  ./hardware/udev-rules/usb-wwan.nix
   ./hardware/video/amdgpu.nix
   ./hardware/video/amdgpu-pro.nix
   ./hardware/video/ati.nix
diff --git a/nixos/modules/programs/digitalbitbox/default.nix b/nixos/modules/programs/digitalbitbox/default.nix
index 3bb2ec82b38e..009697f98302 100644
--- a/nixos/modules/programs/digitalbitbox/default.nix
+++ b/nixos/modules/programs/digitalbitbox/default.nix
@@ -26,7 +26,7 @@ in
 
   config = mkIf cfg.enable {
     environment.systemPackages = [ cfg.package ];
-    hardware.digitalbitbox.enable = true;
+    hardware.enableAllUdevRules = true;
   };
 
   meta = {
diff --git a/nixos/modules/programs/digitalbitbox/doc.xml b/nixos/modules/programs/digitalbitbox/doc.xml
index 871abddca4c3..dc1356102c3a 100644
--- a/nixos/modules/programs/digitalbitbox/doc.xml
+++ b/nixos/modules/programs/digitalbitbox/doc.xml
@@ -40,7 +40,7 @@
   <para>
    The digitalbitbox hardware package enables the udev rules for Digital Bitbox devices and may be installed as follows:
 <programlisting>
-<xref linkend="opt-hardware.digitalbitbox.enable"/> = true;
+<xref linkend="opt-hardware.enableAllUdevRules"/> = true;
 </programlisting>
   </para>
 
diff --git a/nixos/modules/rename.nix b/nixos/modules/rename.nix
index 0c7c45a4708b..8768bf83c498 100644
--- a/nixos/modules/rename.nix
+++ b/nixos/modules/rename.nix
@@ -280,6 +280,16 @@ with lib;
     (mkRemovedOptionModule [ "services" "redis" "appendOnlyFilename" ] "This option was never used.")
     (mkRemovedOptionModule [ "services" "redis" "pidFile" ] "This option was removed.")
 
+    # Udev Rules
+    (mkRenamedOptionModule [ "hardware" "digitalbitbox" "enable" ] [ "hardware" "enableAllUdevRules" ])
+    (mkRenamedOptionModule [ "hardware" "ledger" "enable" ] [ "hardware" "enableAllUdevRules" ])
+    (mkRenamedOptionModule [ "hardware" "logitech" "enable" ] [ "hardware" "enableAllUdevRules" ])
+    (mkRemovedOptionModule [ "hardware" "logitech" "enableGraphical" ] "This option was removed.")
+    (mkRenamedOptionModule [ "hardware" "nitrokey" "enable" ] [ "hardware" "enableAllUdevRules" ])
+    (mkRemovedOptionModule [ "hardware" "nitrokey" "group" ] "This option was removed.")
+    (mkRenamedOptionModule [ "hardware" "onlykey" "enable" ] [ "hardware" "enableAllUdevRules" ])
+    (mkRenamedOptionModule [ "hardware" "usbWwan" "enable" ] [ "hardware" "enableAllUdevRules" ])
+
   ] ++ (forEach [ "blackboxExporter" "collectdExporter" "fritzboxExporter"
                    "jsonExporter" "minioExporter" "nginxExporter" "nodeExporter"
                    "snmpExporter" "unifiExporter" "varnishExporter" ]
