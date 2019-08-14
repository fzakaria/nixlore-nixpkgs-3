From: "worldofpeace" <worldofpeace@protonmail.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/release: rename iso_graphical to iso_plasma5
Date: Wed, 14 Aug 2019 20:33:50 +0000
Message-ID: <66640.patch.0f2536f15b6c@nixpkgs.nixlore.dev>
In-Reply-To: <66640@nixpkgs.nixlore.dev>
References: <66640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66640/commits/0f2536f15b6c8ec841ea6b9c761602612f6cf75f
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

And all the other things and paths to match it
---
 ...stallation-cd-graphical-kde-new-kernel.nix |  7 ---
 .../cd-dvd/installation-cd-graphical-kde.nix  | 48 -------------------
 ...lation-cd-graphical-plasma5-new-kernel.nix |  7 +++
 .../installation-cd-graphical-plasma5.nix     | 48 +++++++++++++++++++
 nixos/release-combined.nix                    |  2 +-
 nixos/release.nix                             |  6 +--
 6 files changed, 59 insertions(+), 59 deletions(-)
 delete mode 100644 nixos/modules/installer/cd-dvd/installation-cd-graphical-kde-new-kernel.nix
 delete mode 100644 nixos/modules/installer/cd-dvd/installation-cd-graphical-kde.nix
 create mode 100644 nixos/modules/installer/cd-dvd/installation-cd-graphical-plasma5-new-kernel.nix
 create mode 100644 nixos/modules/installer/cd-dvd/installation-cd-graphical-plasma5.nix

diff --git a/nixos/modules/installer/cd-dvd/installation-cd-graphical-kde-new-kernel.nix b/nixos/modules/installer/cd-dvd/installation-cd-graphical-kde-new-kernel.nix
deleted file mode 100644
index 3336d512cfd8..000000000000
--- a/nixos/modules/installer/cd-dvd/installation-cd-graphical-kde-new-kernel.nix
+++ /dev/null
@@ -1,7 +0,0 @@
-{ pkgs, ... }:
-
-{
-  imports = [ ./installation-cd-graphical-kde.nix ];
-
-  boot.kernelPackages = pkgs.linuxPackages_latest;
-}
diff --git a/nixos/modules/installer/cd-dvd/installation-cd-graphical-kde.nix b/nixos/modules/installer/cd-dvd/installation-cd-graphical-kde.nix
deleted file mode 100644
index e00d3f7535b2..000000000000
--- a/nixos/modules/installer/cd-dvd/installation-cd-graphical-kde.nix
+++ /dev/null
@@ -1,48 +0,0 @@
-# This module defines a NixOS installation CD that contains X11 and
-# Plasma 5.
-
-{ config, lib, pkgs, ... }:
-
-with lib;
-
-{
-  imports = [ ./installation-cd-graphical-base.nix ];
-
-  services.xserver = {
-    desktopManager.plasma5 = {
-      enable = true;
-    };
-
-    # Automatically login as nixos.
-    displayManager.sddm = {
-      enable = true;
-      autoLogin = {
-        enable = true;
-        user = "nixos";
-      };
-    };
-  };
-
-  environment.systemPackages = with pkgs; [
-    # Graphical text editor
-    kate
-  ];
-
-  system.activationScripts.installerDesktop = let
-
-    # Comes from documentation.nix when xserver and nixos.enable are true.
-    manualDesktopFile = "/run/current-system/sw/share/applications/nixos-manual.desktop";
-
-    homeDir = "/home/nixos/";
-    desktopDir = homeDir + "Desktop/";
-
-  in ''
-    mkdir -p ${desktopDir}
-    chown nixos ${homeDir} ${desktopDir}
-
-    ln -sfT ${manualDesktopFile} ${desktopDir + "nixos-manual.desktop"}
-    ln -sfT ${pkgs.gparted}/share/applications/gparted.desktop ${desktopDir + "gparted.desktop"}
-    ln -sfT ${pkgs.konsole}/share/applications/org.kde.konsole.desktop ${desktopDir + "org.kde.konsole.desktop"}
-  '';
-
-}
diff --git a/nixos/modules/installer/cd-dvd/installation-cd-graphical-plasma5-new-kernel.nix b/nixos/modules/installer/cd-dvd/installation-cd-graphical-plasma5-new-kernel.nix
new file mode 100644
index 000000000000..d98325a99ac2
--- /dev/null
+++ b/nixos/modules/installer/cd-dvd/installation-cd-graphical-plasma5-new-kernel.nix
@@ -0,0 +1,7 @@
+{ pkgs, ... }:
+
+{
+  imports = [ ./installation-cd-graphical-plasma5.nix ];
+
+  boot.kernelPackages = pkgs.linuxPackages_latest;
+}
diff --git a/nixos/modules/installer/cd-dvd/installation-cd-graphical-plasma5.nix b/nixos/modules/installer/cd-dvd/installation-cd-graphical-plasma5.nix
new file mode 100644
index 000000000000..e00d3f7535b2
--- /dev/null
+++ b/nixos/modules/installer/cd-dvd/installation-cd-graphical-plasma5.nix
@@ -0,0 +1,48 @@
+# This module defines a NixOS installation CD that contains X11 and
+# Plasma 5.
+
+{ config, lib, pkgs, ... }:
+
+with lib;
+
+{
+  imports = [ ./installation-cd-graphical-base.nix ];
+
+  services.xserver = {
+    desktopManager.plasma5 = {
+      enable = true;
+    };
+
+    # Automatically login as nixos.
+    displayManager.sddm = {
+      enable = true;
+      autoLogin = {
+        enable = true;
+        user = "nixos";
+      };
+    };
+  };
+
+  environment.systemPackages = with pkgs; [
+    # Graphical text editor
+    kate
+  ];
+
+  system.activationScripts.installerDesktop = let
+
+    # Comes from documentation.nix when xserver and nixos.enable are true.
+    manualDesktopFile = "/run/current-system/sw/share/applications/nixos-manual.desktop";
+
+    homeDir = "/home/nixos/";
+    desktopDir = homeDir + "Desktop/";
+
+  in ''
+    mkdir -p ${desktopDir}
+    chown nixos ${homeDir} ${desktopDir}
+
+    ln -sfT ${manualDesktopFile} ${desktopDir + "nixos-manual.desktop"}
+    ln -sfT ${pkgs.gparted}/share/applications/gparted.desktop ${desktopDir + "gparted.desktop"}
+    ln -sfT ${pkgs.konsole}/share/applications/org.kde.konsole.desktop ${desktopDir + "org.kde.konsole.desktop"}
+  '';
+
+}
diff --git a/nixos/release-combined.nix b/nixos/release-combined.nix
index ca9c6f9a7f91..b46731863cab 100644
--- a/nixos/release-combined.nix
+++ b/nixos/release-combined.nix
@@ -54,7 +54,7 @@ in rec {
         (all nixos.dummy)
         (all nixos.manual)
 
-        nixos.iso_graphical.x86_64-linux or []
+        nixos.iso_plasma5.x86_64-linux or []
         nixos.iso_minimal.aarch64-linux or []
         nixos.iso_minimal.i686-linux or []
         nixos.iso_minimal.x86_64-linux or []
diff --git a/nixos/release.nix b/nixos/release.nix
index 9109f5751eb5..512ba7143977 100644
--- a/nixos/release.nix
+++ b/nixos/release.nix
@@ -149,9 +149,9 @@ in rec {
     inherit system;
   });
 
-  iso_graphical = forMatchingSystems [ "x86_64-linux" ] (system: makeIso {
-    module = ./modules/installer/cd-dvd/installation-cd-graphical-kde.nix;
-    type = "graphical";
+  iso_plasma5 = forMatchingSystems [ "x86_64-linux" ] (system: makeIso {
+    module = ./modules/installer/cd-dvd/installation-cd-graphical-plasma5.nix;
+    type = "plasma5";
     inherit system;
   });
 
