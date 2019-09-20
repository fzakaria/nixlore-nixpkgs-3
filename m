From: "Matthew Bauer" <mjbauer95@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/8] nixos/udev-rules: move opinionated modules back out
Date: Fri, 20 Sep 2019 21:22:17 +0000
Message-ID: <69168.patch.4e4953b4c54f@nixpkgs.nixlore.dev>
In-Reply-To: <69168@nixpkgs.nixlore.dev>
References: <69168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69168/commits/4e4953b4c54fb80ec42c3e30844d7756bb5816d9
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These are not necessarily useful to everyone. Better to leave them as
is.
---
 nixos/modules/hardware/acpilight.nix          | 24 ++++++++
 nixos/modules/hardware/bladeRF.nix            | 28 +++++++++
 nixos/modules/hardware/brightnessctl.nix      | 31 ++++++++++
 nixos/modules/hardware/pcmcia.nix             | 59 +++++++++++++++++++
 nixos/modules/hardware/steam-hardware.nix     | 25 ++++++++
 .../modules/hardware/udev-rules/acpilight.nix | 24 --------
 nixos/modules/hardware/udev-rules/bladeRF.nix | 28 ---------
 .../hardware/udev-rules/brightnessctl.nix     | 31 ----------
 nixos/modules/hardware/udev-rules/pcmcia.nix  | 59 -------------------
 .../hardware/udev-rules/steam-hardware.nix    | 25 --------
 nixos/modules/module-list.nix                 | 10 ++--
 11 files changed, 172 insertions(+), 172 deletions(-)
 create mode 100644 nixos/modules/hardware/acpilight.nix
 create mode 100644 nixos/modules/hardware/bladeRF.nix
 create mode 100644 nixos/modules/hardware/brightnessctl.nix
 create mode 100644 nixos/modules/hardware/pcmcia.nix
 create mode 100644 nixos/modules/hardware/steam-hardware.nix
 delete mode 100644 nixos/modules/hardware/udev-rules/acpilight.nix
 delete mode 100644 nixos/modules/hardware/udev-rules/bladeRF.nix
 delete mode 100644 nixos/modules/hardware/udev-rules/brightnessctl.nix
 delete mode 100644 nixos/modules/hardware/udev-rules/pcmcia.nix
 delete mode 100644 nixos/modules/hardware/udev-rules/steam-hardware.nix

diff --git a/nixos/modules/hardware/acpilight.nix b/nixos/modules/hardware/acpilight.nix
new file mode 100644
index 000000000000..34e8a2220965
--- /dev/null
+++ b/nixos/modules/hardware/acpilight.nix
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
diff --git a/nixos/modules/hardware/bladeRF.nix b/nixos/modules/hardware/bladeRF.nix
new file mode 100644
index 000000000000..925443477143
--- /dev/null
+++ b/nixos/modules/hardware/bladeRF.nix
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
diff --git a/nixos/modules/hardware/brightnessctl.nix b/nixos/modules/hardware/brightnessctl.nix
new file mode 100644
index 000000000000..2d54398d10df
--- /dev/null
+++ b/nixos/modules/hardware/brightnessctl.nix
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
diff --git a/nixos/modules/hardware/pcmcia.nix b/nixos/modules/hardware/pcmcia.nix
new file mode 100644
index 000000000000..d7d002ae6c8a
--- /dev/null
+++ b/nixos/modules/hardware/pcmcia.nix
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
diff --git a/nixos/modules/hardware/steam-hardware.nix b/nixos/modules/hardware/steam-hardware.nix
new file mode 100644
index 000000000000..378aeffe71b5
--- /dev/null
+++ b/nixos/modules/hardware/steam-hardware.nix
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
diff --git a/nixos/modules/hardware/udev-rules/acpilight.nix b/nixos/modules/hardware/udev-rules/acpilight.nix
deleted file mode 100644
index 34e8a2220965..000000000000
--- a/nixos/modules/hardware/udev-rules/acpilight.nix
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
diff --git a/nixos/modules/hardware/udev-rules/bladeRF.nix b/nixos/modules/hardware/udev-rules/bladeRF.nix
deleted file mode 100644
index 925443477143..000000000000
--- a/nixos/modules/hardware/udev-rules/bladeRF.nix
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
diff --git a/nixos/modules/hardware/udev-rules/brightnessctl.nix b/nixos/modules/hardware/udev-rules/brightnessctl.nix
deleted file mode 100644
index 2d54398d10df..000000000000
--- a/nixos/modules/hardware/udev-rules/brightnessctl.nix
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
diff --git a/nixos/modules/hardware/udev-rules/pcmcia.nix b/nixos/modules/hardware/udev-rules/pcmcia.nix
deleted file mode 100644
index d7d002ae6c8a..000000000000
--- a/nixos/modules/hardware/udev-rules/pcmcia.nix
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
diff --git a/nixos/modules/hardware/udev-rules/steam-hardware.nix b/nixos/modules/hardware/udev-rules/steam-hardware.nix
deleted file mode 100644
index 378aeffe71b5..000000000000
--- a/nixos/modules/hardware/udev-rules/steam-hardware.nix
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
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 5931b7f05c7d..ac7652194249 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -40,8 +40,11 @@
   ./config/vpnc.nix
   ./config/vte.nix
   ./config/zram.nix
+  ./hardware/acpilight.nix
   ./hardware/all-firmware.nix
   ./hardware/all-udev-rules.nix
+  ./hardware/bladeRF.nix
+  ./hardware/brightnessctl.nix
   ./hardware/ckb-next.nix
   ./hardware/cpu/amd-microcode.nix
   ./hardware/cpu/intel-microcode.nix
@@ -53,13 +56,10 @@
   ./hardware/network/intel-2200bg.nix
   ./hardware/opengl.nix
   ./hardware/openrazer.nix
+  ./hardware/pcmcia.nix
   ./hardware/printers.nix
   ./hardware/raid/hpsa.nix
-  ./hardware/udev-rules/acpilight.nix
-  ./hardware/udev-rules/bladeRF.nix
-  ./hardware/udev-rules/brightnessctl.nix
-  ./hardware/udev-rules/pcmcia.nix
-  ./hardware/udev-rules/steam-hardware.nix
+  ./hardware/steam-hardware.nix
   ./hardware/video/amdgpu.nix
   ./hardware/video/amdgpu-pro.nix
   ./hardware/video/ati.nix
