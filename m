From: "Matthew Bauer" <mjbauer95@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/8] nixos/hardware: move udev rules to own directory
Date: Fri, 20 Sep 2019 21:22:10 +0000
Message-ID: <69168.patch.8d5d7ec5acb5@nixpkgs.nixlore.dev>
In-Reply-To: <69168@nixpkgs.nixlore.dev>
References: <69168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69168/commits/8d5d7ec5acb5e1ce7777055499121ac95ebf9aa8
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/hardware/acpilight.nix          | 24 --------
 nixos/modules/hardware/bladeRF.nix            | 28 ---------
 nixos/modules/hardware/brightnessctl.nix      | 31 ----------
 nixos/modules/hardware/digitalbitbox.nix      | 30 ----------
 nixos/modules/hardware/ledger.nix             | 14 -----
 nixos/modules/hardware/logitech.nix           | 28 ---------
 nixos/modules/hardware/nitrokey.nix           | 41 -------------
 nixos/modules/hardware/onlykey.nix            | 33 -----------
 nixos/modules/hardware/onlykey.udev           |  4 --
 nixos/modules/hardware/pcmcia.nix             | 59 -------------------
 nixos/modules/hardware/steam-hardware.nix     | 25 --------
 .../modules/hardware/udev-rules/acpilight.nix | 24 ++++++++
 nixos/modules/hardware/udev-rules/bladeRF.nix | 28 +++++++++
 .../hardware/udev-rules/brightnessctl.nix     | 31 ++++++++++
 .../hardware/udev-rules/digitalbitbox.nix     | 30 ++++++++++
 nixos/modules/hardware/udev-rules/ledger.nix  | 14 +++++
 .../modules/hardware/udev-rules/logitech.nix  | 28 +++++++++
 .../modules/hardware/udev-rules/nitrokey.nix  | 41 +++++++++++++
 nixos/modules/hardware/udev-rules/onlykey.nix | 33 +++++++++++
 .../modules/hardware/udev-rules/onlykey.udev  |  4 ++
 nixos/modules/hardware/udev-rules/pcmcia.nix  | 59 +++++++++++++++++++
 .../hardware/udev-rules/steam-hardware.nix    | 25 ++++++++
 .../modules/hardware/udev-rules/usb-wwan.nix  | 26 ++++++++
 nixos/modules/hardware/usb-wwan.nix           | 26 --------
 nixos/modules/module-list.nix                 | 22 +++----
 25 files changed, 354 insertions(+), 354 deletions(-)
 delete mode 100644 nixos/modules/hardware/acpilight.nix
 delete mode 100644 nixos/modules/hardware/bladeRF.nix
 delete mode 100644 nixos/modules/hardware/brightnessctl.nix
 delete mode 100644 nixos/modules/hardware/digitalbitbox.nix
 delete mode 100644 nixos/modules/hardware/ledger.nix
 delete mode 100644 nixos/modules/hardware/logitech.nix
 delete mode 100644 nixos/modules/hardware/nitrokey.nix
 delete mode 100644 nixos/modules/hardware/onlykey.nix
 delete mode 100644 nixos/modules/hardware/onlykey.udev
 delete mode 100644 nixos/modules/hardware/pcmcia.nix
 delete mode 100644 nixos/modules/hardware/steam-hardware.nix
 create mode 100644 nixos/modules/hardware/udev-rules/acpilight.nix
 create mode 100644 nixos/modules/hardware/udev-rules/bladeRF.nix
 create mode 100644 nixos/modules/hardware/udev-rules/brightnessctl.nix
 create mode 100644 nixos/modules/hardware/udev-rules/digitalbitbox.nix
 create mode 100644 nixos/modules/hardware/udev-rules/ledger.nix
 create mode 100644 nixos/modules/hardware/udev-rules/logitech.nix
 create mode 100644 nixos/modules/hardware/udev-rules/nitrokey.nix
 create mode 100644 nixos/modules/hardware/udev-rules/onlykey.nix
 create mode 100644 nixos/modules/hardware/udev-rules/onlykey.udev
 create mode 100644 nixos/modules/hardware/udev-rules/pcmcia.nix
 create mode 100644 nixos/modules/hardware/udev-rules/steam-hardware.nix
 create mode 100644 nixos/modules/hardware/udev-rules/usb-wwan.nix
 delete mode 100644 nixos/modules/hardware/usb-wwan.nix

diff --git a/nixos/modules/hardware/acpilight.nix b/nixos/modules/hardware/acpilight.nix
deleted file mode 100644
index 34e8a2220965..000000000000
--- a/nixos/modules/hardware/acpilight.nix
+++ /dev/null
@@ -1,24 +0,0 @@
-{ config, lib, pkgs, ... }:
-
-with lib;
-let
-  cfg = config.hardware.acpilight;
-in
-{
-  options = {
-    hardware.acpilight = {
-      enable = mkOption {
-        default = false;
-        type = types.bool;
-        description = ''
-          Enable acpilight.
-          This will allow brightness control via xbacklight from users in the video group
-        '';
-      };
-    };
-  };
-
-  config = mkIf cfg.enable {
-    services.udev.packages = with pkgs; [ acpilight ];
-  };
-}
diff --git a/nixos/modules/hardware/bladeRF.nix b/nixos/modules/hardware/bladeRF.nix
deleted file mode 100644
index 925443477143..000000000000
--- a/nixos/modules/hardware/bladeRF.nix
+++ /dev/null
@@ -1,28 +0,0 @@
-{ config, lib, pkgs, ... }:
-
-with lib;
-
-let
-  cfg = config.hardware.bladeRF;
-
-in
-
-{
-  options.hardware.bladeRF = {
-    enable = mkOption {
-      type = types.bool;
-      default = false;
-      description = ''
-        Enables udev rules for BladeRF devices. By default grants access
-        to users in the "bladerf" group. You may want to install the
-        libbladeRF package.
-      '';
-    };
-
-  };
-
-  config = mkIf cfg.enable {
-    services.udev.packages = [ pkgs.libbladeRF ];
-    users.groups.bladerf = {};
-  };
-}
\ No newline at end of file
diff --git a/nixos/modules/hardware/brightnessctl.nix b/nixos/modules/hardware/brightnessctl.nix
deleted file mode 100644
index 2d54398d10df..000000000000
--- a/nixos/modules/hardware/brightnessctl.nix
+++ /dev/null
@@ -1,31 +0,0 @@
-{ config, lib, pkgs, ... }:
-
-with lib;
-let
-  cfg = config.hardware.brightnessctl;
-in
-{
-
-  options = {
-
-    hardware.brightnessctl = {
-
-      enable = mkOption {
-        default = false;
-        type = types.bool;
-        description = ''
-          Enable brightnessctl in userspace.
-          This will allow brightness control from users in the video group.
-        '';
-
-      };
-    };
-  };
-
-
-  config = mkIf cfg.enable {
-    services.udev.packages = with pkgs; [ brightnessctl ];
-    environment.systemPackages = with pkgs; [ brightnessctl ];
-  };
-
-}
diff --git a/nixos/modules/hardware/digitalbitbox.nix b/nixos/modules/hardware/digitalbitbox.nix
deleted file mode 100644
index 0888cfbef2a8..000000000000
--- a/nixos/modules/hardware/digitalbitbox.nix
+++ /dev/null
@@ -1,30 +0,0 @@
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
-
-    package = mkOption {
-      type = types.package;
-      default = pkgs.digitalbitbox;
-      defaultText = "pkgs.digitalbitbox";
-      description = "The Digital Bitbox package to use. This can be used to install a package with udev rules that differ from the defaults.";
-    };
-  };
-
-  config = mkIf cfg.enable {
-    services.udev.packages = [ cfg.package ];
-  };
-}
diff --git a/nixos/modules/hardware/ledger.nix b/nixos/modules/hardware/ledger.nix
deleted file mode 100644
index 41abe74315a0..000000000000
--- a/nixos/modules/hardware/ledger.nix
+++ /dev/null
@@ -1,14 +0,0 @@
-{ config, lib, pkgs, ... }:
-
-with lib;
-
-let
-  cfg = config.hardware.ledger;
-
-in {
-  options.hardware.ledger.enable = mkEnableOption "udev rules for Ledger devices";
-
-  config = mkIf cfg.enable {
-    services.udev.packages = [ pkgs.ledger-udev-rules ];
-  };
-}
diff --git a/nixos/modules/hardware/logitech.nix b/nixos/modules/hardware/logitech.nix
deleted file mode 100644
index d6f43bdddcc8..000000000000
--- a/nixos/modules/hardware/logitech.nix
+++ /dev/null
@@ -1,28 +0,0 @@
-{ config, lib, pkgs, ... }:
-
-with lib;
-
-let
-  cfg = config.hardware.logitech;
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
-    services.udev.packages = with pkgs; [ logitech-udev-rules ];
-  };
-}
diff --git a/nixos/modules/hardware/nitrokey.nix b/nixos/modules/hardware/nitrokey.nix
deleted file mode 100644
index 02e4c3f46f8d..000000000000
--- a/nixos/modules/hardware/nitrokey.nix
+++ /dev/null
@@ -1,41 +0,0 @@
-{ config, lib, pkgs, ... }:
-
-with lib;
-
-let
-
-  cfg = config.hardware.nitrokey;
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
-    services.udev.packages = [
-      (pkgs.nitrokey-udev-rules.override (attrs:
-        { inherit (cfg) group; }
-      ))
-    ];
-    users.groups.${cfg.group} = {};
-  };
-}
diff --git a/nixos/modules/hardware/onlykey.nix b/nixos/modules/hardware/onlykey.nix
deleted file mode 100644
index b6820fe01911..000000000000
--- a/nixos/modules/hardware/onlykey.nix
+++ /dev/null
@@ -1,33 +0,0 @@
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
-    services.udev.extraRules = builtin.readFile ./onlykey.udev;
-  };
-
-
-}
diff --git a/nixos/modules/hardware/onlykey.udev b/nixos/modules/hardware/onlykey.udev
deleted file mode 100644
index 6583530e5684..000000000000
--- a/nixos/modules/hardware/onlykey.udev
+++ /dev/null
@@ -1,4 +0,0 @@
-ATTRS{idVendor}=="16c0", ATTRS{idProduct}=="04[789B]?", ENV{ID_MM_DEVICE_IGNORE}="1"
-ATTRS{idVendor}=="16c0", ATTRS{idProduct}=="04[789A]?", ENV{MTP_NO_PROBE}="1"
-SUBSYSTEMS=="usb", ATTRS{idVendor}=="16c0", ATTRS{idProduct}=="04[789ABCD]?", GROUP+="plugdev"
-KERNEL=="ttyACM*", ATTRS{idVendor}=="16c0", ATTRS{idProduct}=="04[789B]?", GROUP+="plugdev"
diff --git a/nixos/modules/hardware/pcmcia.nix b/nixos/modules/hardware/pcmcia.nix
deleted file mode 100644
index d7d002ae6c8a..000000000000
--- a/nixos/modules/hardware/pcmcia.nix
+++ /dev/null
@@ -1,59 +0,0 @@
-{ config, lib, pkgs, ... }:
-
-with lib;
-
-let
-
-  pcmciaUtils = pkgs.pcmciaUtils.passthru.function {
-    inherit (config.hardware.pcmcia) firmware config;
-  };
-
-in
-
-
-{
-  ###### interface
-
-  options = {
-
-    hardware.pcmcia = {
-      enable = mkOption {
-        type = types.bool;
-        default = false;
-        description = ''
-          Enable this option to support PCMCIA card.
-        '';
-      };
-
-      firmware = mkOption {
-        type = types.listOf types.path;
-        default = [];
-        description = ''
-          List of firmware used to handle specific PCMCIA card.
-        '';
-      };
-
-      config = mkOption {
-        default = null;
-        description = ''
-          Path to the configuration file which maps the memory, IRQs
-          and ports used by the PCMCIA hardware.
-        '';
-      };
-    };
-
-  };
-
-  ###### implementation
-
-  config = mkIf config.hardware.pcmcia.enable {
-
-    boot.kernelModules = [ "pcmcia" ];
-
-    services.udev.packages = [ pcmciaUtils ];
-
-    environment.systemPackages = [ pcmciaUtils ];
-
-  };
-
-}
diff --git a/nixos/modules/hardware/steam-hardware.nix b/nixos/modules/hardware/steam-hardware.nix
deleted file mode 100644
index 378aeffe71b5..000000000000
--- a/nixos/modules/hardware/steam-hardware.nix
+++ /dev/null
@@ -1,25 +0,0 @@
-{ config, lib, pkgs, ... }:
-
-with lib;
-
-let
-
-  cfg = config.hardware.steam-hardware;
-
-in
-
-{
-  options.hardware.steam-hardware = {
-    enable = mkOption {
-      type = types.bool;
-      default = false;
-      description = "Enable udev rules for Steam hardware such as the Steam Controller, other supported controllers and the HTC Vive";
-    };
-  };
-
-  config = mkIf cfg.enable {
-    services.udev.packages = [
-      pkgs.steamPackages.steam
-    ];
-  };
-}
diff --git a/nixos/modules/hardware/udev-rules/acpilight.nix b/nixos/modules/hardware/udev-rules/acpilight.nix
new file mode 100644
index 000000000000..34e8a2220965
--- /dev/null
+++ b/nixos/modules/hardware/udev-rules/acpilight.nix
@@ -0,0 +1,24 @@
+{ config, lib, pkgs, ... }:
+
+with lib;
+let
+  cfg = config.hardware.acpilight;
+in
+{
+  options = {
+    hardware.acpilight = {
+      enable = mkOption {
+        default = false;
+        type = types.bool;
+        description = ''
+          Enable acpilight.
+          This will allow brightness control via xbacklight from users in the video group
+        '';
+      };
+    };
+  };
+
+  config = mkIf cfg.enable {
+    services.udev.packages = with pkgs; [ acpilight ];
+  };
+}
diff --git a/nixos/modules/hardware/udev-rules/bladeRF.nix b/nixos/modules/hardware/udev-rules/bladeRF.nix
new file mode 100644
index 000000000000..925443477143
--- /dev/null
+++ b/nixos/modules/hardware/udev-rules/bladeRF.nix
@@ -0,0 +1,28 @@
+{ config, lib, pkgs, ... }:
+
+with lib;
+
+let
+  cfg = config.hardware.bladeRF;
+
+in
+
+{
+  options.hardware.bladeRF = {
+    enable = mkOption {
+      type = types.bool;
+      default = false;
+      description = ''
+        Enables udev rules for BladeRF devices. By default grants access
+        to users in the "bladerf" group. You may want to install the
+        libbladeRF package.
+      '';
+    };
+
+  };
+
+  config = mkIf cfg.enable {
+    services.udev.packages = [ pkgs.libbladeRF ];
+    users.groups.bladerf = {};
+  };
+}
\ No newline at end of file
diff --git a/nixos/modules/hardware/udev-rules/brightnessctl.nix b/nixos/modules/hardware/udev-rules/brightnessctl.nix
new file mode 100644
index 000000000000..2d54398d10df
--- /dev/null
+++ b/nixos/modules/hardware/udev-rules/brightnessctl.nix
@@ -0,0 +1,31 @@
+{ config, lib, pkgs, ... }:
+
+with lib;
+let
+  cfg = config.hardware.brightnessctl;
+in
+{
+
+  options = {
+
+    hardware.brightnessctl = {
+
+      enable = mkOption {
+        default = false;
+        type = types.bool;
+        description = ''
+          Enable brightnessctl in userspace.
+          This will allow brightness control from users in the video group.
+        '';
+
+      };
+    };
+  };
+
+
+  config = mkIf cfg.enable {
+    services.udev.packages = with pkgs; [ brightnessctl ];
+    environment.systemPackages = with pkgs; [ brightnessctl ];
+  };
+
+}
diff --git a/nixos/modules/hardware/udev-rules/digitalbitbox.nix b/nixos/modules/hardware/udev-rules/digitalbitbox.nix
new file mode 100644
index 000000000000..0888cfbef2a8
--- /dev/null
+++ b/nixos/modules/hardware/udev-rules/digitalbitbox.nix
@@ -0,0 +1,30 @@
+{ config, lib, pkgs, ... }:
+
+with lib;
+
+let
+  cfg = config.hardware.digitalbitbox;
+in
+
+{
+  options.hardware.digitalbitbox = {
+    enable = mkOption {
+      type = types.bool;
+      default = false;
+      description = ''
+        Enables udev rules for Digital Bitbox devices.
+      '';
+    };
+
+    package = mkOption {
+      type = types.package;
+      default = pkgs.digitalbitbox;
+      defaultText = "pkgs.digitalbitbox";
+      description = "The Digital Bitbox package to use. This can be used to install a package with udev rules that differ from the defaults.";
+    };
+  };
+
+  config = mkIf cfg.enable {
+    services.udev.packages = [ cfg.package ];
+  };
+}
diff --git a/nixos/modules/hardware/udev-rules/ledger.nix b/nixos/modules/hardware/udev-rules/ledger.nix
new file mode 100644
index 000000000000..41abe74315a0
--- /dev/null
+++ b/nixos/modules/hardware/udev-rules/ledger.nix
@@ -0,0 +1,14 @@
+{ config, lib, pkgs, ... }:
+
+with lib;
+
+let
+  cfg = config.hardware.ledger;
+
+in {
+  options.hardware.ledger.enable = mkEnableOption "udev rules for Ledger devices";
+
+  config = mkIf cfg.enable {
+    services.udev.packages = [ pkgs.ledger-udev-rules ];
+  };
+}
diff --git a/nixos/modules/hardware/udev-rules/logitech.nix b/nixos/modules/hardware/udev-rules/logitech.nix
new file mode 100644
index 000000000000..d6f43bdddcc8
--- /dev/null
+++ b/nixos/modules/hardware/udev-rules/logitech.nix
@@ -0,0 +1,28 @@
+{ config, lib, pkgs, ... }:
+
+with lib;
+
+let
+  cfg = config.hardware.logitech;
+
+in {
+  options.hardware.logitech = {
+    enable = mkEnableOption "Logitech Devices";
+
+    enableGraphical = mkOption {
+      type = types.bool;
+      default = false;
+      description = "Enable graphical support applications.";
+    };
+  };
+
+  config = lib.mkIf cfg.enable {
+    environment.systemPackages = [
+      pkgs.ltunify
+    ] ++ lib.optional cfg.enableGraphical pkgs.solaar;
+
+    # ltunifi and solaar both provide udev rules but the most up-to-date have been split
+    # out into a dedicated derivation
+    services.udev.packages = with pkgs; [ logitech-udev-rules ];
+  };
+}
diff --git a/nixos/modules/hardware/udev-rules/nitrokey.nix b/nixos/modules/hardware/udev-rules/nitrokey.nix
new file mode 100644
index 000000000000..02e4c3f46f8d
--- /dev/null
+++ b/nixos/modules/hardware/udev-rules/nitrokey.nix
@@ -0,0 +1,41 @@
+{ config, lib, pkgs, ... }:
+
+with lib;
+
+let
+
+  cfg = config.hardware.nitrokey;
+
+in
+
+{
+  options.hardware.nitrokey = {
+    enable = mkOption {
+      type = types.bool;
+      default = false;
+      description = ''
+        Enables udev rules for Nitrokey devices. By default grants access
+        to users in the "nitrokey" group. You may want to install the
+        nitrokey-app package, depending on your device and needs.
+      '';
+    };
+
+    group = mkOption {
+      type = types.str;
+      default = "nitrokey";
+      example = "wheel";
+      description = ''
+        Grant access to Nitrokey devices to users in this group.
+      '';
+    };
+  };
+
+  config = mkIf cfg.enable {
+    services.udev.packages = [
+      (pkgs.nitrokey-udev-rules.override (attrs:
+        { inherit (cfg) group; }
+      ))
+    ];
+    users.groups.${cfg.group} = {};
+  };
+}
diff --git a/nixos/modules/hardware/udev-rules/onlykey.nix b/nixos/modules/hardware/udev-rules/onlykey.nix
new file mode 100644
index 000000000000..b6820fe01911
--- /dev/null
+++ b/nixos/modules/hardware/udev-rules/onlykey.nix
@@ -0,0 +1,33 @@
+{ config, lib, ... }:
+
+with lib;
+
+{
+
+  ####### interface
+
+  options = {
+
+    hardware.onlykey = {
+      enable = mkOption {
+        type = types.bool;
+        default = false;
+        description = ''
+          Enable OnlyKey device (https://crp.to/p/) support.
+        '';
+      };
+    };
+
+  };
+
+  ## As per OnlyKey's documentation piece (hhttps://docs.google.com/document/d/1Go_Rs218fKUx-j_JKhddbSVTqY6P0vQO831t2MKCJC8),
+  ## it is important to add udev rule for OnlyKey for it to work on Linux
+
+  ####### implementation
+
+  config = mkIf config.hardware.onlykey.enable {
+    services.udev.extraRules = builtin.readFile ./onlykey.udev;
+  };
+
+
+}
diff --git a/nixos/modules/hardware/udev-rules/onlykey.udev b/nixos/modules/hardware/udev-rules/onlykey.udev
new file mode 100644
index 000000000000..6583530e5684
--- /dev/null
+++ b/nixos/modules/hardware/udev-rules/onlykey.udev
@@ -0,0 +1,4 @@
+ATTRS{idVendor}=="16c0", ATTRS{idProduct}=="04[789B]?", ENV{ID_MM_DEVICE_IGNORE}="1"
+ATTRS{idVendor}=="16c0", ATTRS{idProduct}=="04[789A]?", ENV{MTP_NO_PROBE}="1"
+SUBSYSTEMS=="usb", ATTRS{idVendor}=="16c0", ATTRS{idProduct}=="04[789ABCD]?", GROUP+="plugdev"
+KERNEL=="ttyACM*", ATTRS{idVendor}=="16c0", ATTRS{idProduct}=="04[789B]?", GROUP+="plugdev"
diff --git a/nixos/modules/hardware/udev-rules/pcmcia.nix b/nixos/modules/hardware/udev-rules/pcmcia.nix
new file mode 100644
index 000000000000..d7d002ae6c8a
--- /dev/null
+++ b/nixos/modules/hardware/udev-rules/pcmcia.nix
@@ -0,0 +1,59 @@
+{ config, lib, pkgs, ... }:
+
+with lib;
+
+let
+
+  pcmciaUtils = pkgs.pcmciaUtils.passthru.function {
+    inherit (config.hardware.pcmcia) firmware config;
+  };
+
+in
+
+
+{
+  ###### interface
+
+  options = {
+
+    hardware.pcmcia = {
+      enable = mkOption {
+        type = types.bool;
+        default = false;
+        description = ''
+          Enable this option to support PCMCIA card.
+        '';
+      };
+
+      firmware = mkOption {
+        type = types.listOf types.path;
+        default = [];
+        description = ''
+          List of firmware used to handle specific PCMCIA card.
+        '';
+      };
+
+      config = mkOption {
+        default = null;
+        description = ''
+          Path to the configuration file which maps the memory, IRQs
+          and ports used by the PCMCIA hardware.
+        '';
+      };
+    };
+
+  };
+
+  ###### implementation
+
+  config = mkIf config.hardware.pcmcia.enable {
+
+    boot.kernelModules = [ "pcmcia" ];
+
+    services.udev.packages = [ pcmciaUtils ];
+
+    environment.systemPackages = [ pcmciaUtils ];
+
+  };
+
+}
diff --git a/nixos/modules/hardware/udev-rules/steam-hardware.nix b/nixos/modules/hardware/udev-rules/steam-hardware.nix
new file mode 100644
index 000000000000..378aeffe71b5
--- /dev/null
+++ b/nixos/modules/hardware/udev-rules/steam-hardware.nix
@@ -0,0 +1,25 @@
+{ config, lib, pkgs, ... }:
+
+with lib;
+
+let
+
+  cfg = config.hardware.steam-hardware;
+
+in
+
+{
+  options.hardware.steam-hardware = {
+    enable = mkOption {
+      type = types.bool;
+      default = false;
+      description = "Enable udev rules for Steam hardware such as the Steam Controller, other supported controllers and the HTC Vive";
+    };
+  };
+
+  config = mkIf cfg.enable {
+    services.udev.packages = [
+      pkgs.steamPackages.steam
+    ];
+  };
+}
diff --git a/nixos/modules/hardware/udev-rules/usb-wwan.nix b/nixos/modules/hardware/udev-rules/usb-wwan.nix
new file mode 100644
index 000000000000..2d20421586a7
--- /dev/null
+++ b/nixos/modules/hardware/udev-rules/usb-wwan.nix
@@ -0,0 +1,26 @@
+{ config, lib, pkgs, ... }:
+
+with lib;
+
+{
+  ###### interface
+
+  options = {
+
+    hardware.usbWwan = {
+      enable = mkOption {
+        type = types.bool;
+        default = false;
+        description = ''
+          Enable this option to support USB WWAN adapters.
+        '';
+      };
+    };
+  };
+
+  ###### implementation
+
+  config = mkIf config.hardware.usbWwan.enable {
+    services.udev.packages = with pkgs; [ usb-modeswitch-data ];
+  };
+}
diff --git a/nixos/modules/hardware/usb-wwan.nix b/nixos/modules/hardware/usb-wwan.nix
deleted file mode 100644
index 2d20421586a7..000000000000
--- a/nixos/modules/hardware/usb-wwan.nix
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
index fb8453f1d537..bb382fdbc043 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -40,31 +40,31 @@
   ./config/vpnc.nix
   ./config/vte.nix
   ./config/zram.nix
-  ./hardware/acpilight.nix
   ./hardware/all-firmware.nix
-  ./hardware/bladeRF.nix
-  ./hardware/brightnessctl.nix
   ./hardware/ckb-next.nix
   ./hardware/cpu/amd-microcode.nix
   ./hardware/cpu/intel-microcode.nix
-  ./hardware/digitalbitbox.nix
   ./hardware/device-tree.nix
   ./hardware/sensor/iio.nix
   ./hardware/ksm.nix
-  ./hardware/ledger.nix
-  ./hardware/logitech.nix
   ./hardware/mcelog.nix
   ./hardware/network/b43.nix
   ./hardware/network/intel-2200bg.nix
-  ./hardware/nitrokey.nix
   ./hardware/opengl.nix
   ./hardware/openrazer.nix
-  ./hardware/pcmcia.nix
   ./hardware/printers.nix
   ./hardware/raid/hpsa.nix
-  ./hardware/steam-hardware.nix
-  ./hardware/usb-wwan.nix
-  ./hardware/onlykey.nix
+  ./hardware/udev-rules/acpilight.nix
+  ./hardware/udev-rules/bladeRF.nix
+  ./hardware/udev-rules/brightnessctl.nix
+  ./hardware/udev-rules/digitalbitbox.nix
+  ./hardware/udev-rules/ledger.nix
+  ./hardware/udev-rules/logitech.nix
+  ./hardware/udev-rules/nitrokey.nix
+  ./hardware/udev-rules/onlykey.nix
+  ./hardware/udev-rules/pcmcia.nix
+  ./hardware/udev-rules/steam-hardware.nix
+  ./hardware/udev-rules/usb-wwan.nix
   ./hardware/video/amdgpu.nix
   ./hardware/video/amdgpu-pro.nix
   ./hardware/video/ati.nix
