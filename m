From: "Herwig Hochleitner" <herwig@bendlas.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] Move cdemu module into programs
Date: Tue, 10 Feb 2015 05:56:13 +0000
Message-ID: <6278.patch.983fddcea892@nixpkgs.nixlore.dev>
In-Reply-To: <6278@nixpkgs.nixlore.dev>
References: <6278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6278/commits/983fddcea892485949923f6e0c947d2bee6ba09c
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/module-list.nix             |  2 +-
 nixos/modules/programs/cdemu.nix          | 49 +++++++++++++++++++++++
 nixos/modules/services/hardware/cdemu.nix | 49 -----------------------
 3 files changed, 50 insertions(+), 50 deletions(-)
 create mode 100644 nixos/modules/programs/cdemu.nix
 delete mode 100644 nixos/modules/services/hardware/cdemu.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 9c5cb6de83c3..244d1b25f52d 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -55,6 +55,7 @@
   ./programs/atop.nix
   ./programs/bash/bash.nix
   ./programs/blcr.nix
+  ./programs/cdemu.nix
   ./programs/command-not-found/command-not-found.nix
   ./programs/dconf.nix
   ./programs/environment.nix
@@ -144,7 +145,6 @@
   ./services/games/minecraft-server.nix
   ./services/hardware/acpid.nix
   ./services/hardware/amd-hybrid-graphics.nix
-  ./services/hardware/cdemu.nix
   ./services/hardware/bluetooth.nix
   ./services/hardware/freefall.nix
   ./services/hardware/nvidia-optimus.nix
diff --git a/nixos/modules/programs/cdemu.nix b/nixos/modules/programs/cdemu.nix
new file mode 100644
index 000000000000..d1b1915eea91
--- /dev/null
+++ b/nixos/modules/programs/cdemu.nix
@@ -0,0 +1,49 @@
+{ config, lib, pkgs, ... }:
+
+with lib;
+
+let cfg = config.programs.cdemu;
+in {
+
+  options = {
+    programs.cdemu = {
+      enable = mkOption {
+        default = false;
+        description = "Whether to enable cdemu for users of appropriate group (default cdrom)";
+      };
+      group = mkOption {
+        default = "cdrom";
+        description = "Required group for users of cdemu";
+      };
+      gui = mkOption {
+        default = true;
+        description = "Whether to install cdemu GUI (gCDEmu)";
+      };
+      image-analyzer = mkOption {
+        default = true;
+        description = "Whether to install image analyzer";
+      };
+    };
+  };
+
+  config = mkIf cfg.enable {
+
+    boot = {
+      extraModulePackages = [ pkgs.linuxPackages.vhba ];
+      kernelModules = [ "vhba" ];
+    };
+
+    services = {
+      udev.extraRules = ''
+        KERNEL=="vhba_ctl", MODE="0660", OWNER="root", GROUP="${cfg.group}"
+      '';
+      dbus.packages = [ pkgs.cdemu-daemon ];
+    };
+
+    environment.systemPackages =
+      [ pkgs.cdemu-daemon pkgs.cdemu-client ]
+      ++ optional cfg.gui pkgs.gcdemu
+      ++ optional cfg.image-analyzer pkgs.image-analyzer;
+  };
+
+}
diff --git a/nixos/modules/services/hardware/cdemu.nix b/nixos/modules/services/hardware/cdemu.nix
deleted file mode 100644
index bca78f6e8033..000000000000
--- a/nixos/modules/services/hardware/cdemu.nix
+++ /dev/null
@@ -1,49 +0,0 @@
-{ config, lib, pkgs, ... }:
-
-with lib;
-
-let cfg = config.services.cdemu;
-in {
-
-  options = {
-    services.cdemu = {
-      enable = mkOption {
-        default = false;
-        description = "Whether to enable cdemu for users of appropriate group (default cdrom)";
-      };
-      group = mkOption {
-        default = "cdrom";
-        description = "Required group for users of cdemu";
-      };
-      gui = mkOption {
-        default = true;
-        description = "Whether to install cdemu GUI (gCDEmu)";
-      };
-      image-analyzer = mkOption {
-        default = true;
-        description = "Whether to install image analyzer";
-      };
-    };
-  };
-
-  config = mkIf cfg.enable {
-
-    boot = {
-      extraModulePackages = [ pkgs.linuxPackages.vhba ];
-      kernelModules = [ "vhba" ];
-    };
-
-    services = {
-      udev.extraRules = ''
-        KERNEL=="vhba_ctl", MODE="0660", OWNER="root", GROUP="${cfg.group}"
-      '';
-      dbus.packages = [ pkgs.cdemu-daemon ];
-    };
-
-    environment.systemPackages =
-      [ pkgs.cdemu-daemon pkgs.cdemu-client ]
-      ++ optional cfg.gui pkgs.gcdemu
-      ++ optional cfg.image-analyzer pkgs.image-analyzer;
-  };
-
-}
