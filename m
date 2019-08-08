From: "worldofpeace" <worldofpeace@protonmail.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] nixos/release: rename iso_graphical to iso_graphical_plasma5
Date: Thu, 08 Aug 2019 04:25:06 +0000
Message-ID: <66313.patch.3ea02066872a@nixpkgs.nixlore.dev>
In-Reply-To: <66313@nixpkgs.nixlore.dev>
References: <66313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66313/commits/3ea02066872aa9d2117068aa68e3df49ea82d9a4
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

And all the other things and paths to match it
---
 ...stallation-cd-graphical-kde-new-kernel.nix |  7 ---
 .../cd-dvd/installation-cd-graphical-kde.nix  | 56 -------------------
 ...lation-cd-graphical-plasma5-new-kernel.nix |  7 +++
 .../installation-cd-graphical-plasma5.nix     | 56 +++++++++++++++++++
 nixos/release-combined.nix                    |  2 +-
 nixos/release.nix                             |  6 +-
 6 files changed, 67 insertions(+), 67 deletions(-)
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
index d010f5264ffd..000000000000
--- a/nixos/modules/installer/cd-dvd/installation-cd-graphical-kde.nix
+++ /dev/null
@@ -1,56 +0,0 @@
-# This module defines a NixOS installation CD that contains X11 and
-# KDE 5.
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
-      enableQt4Support = false;
-    };
-
-    # Enable touchpad support for many laptops.
-    synaptics.enable = true;
-  };
-
-  environment.systemPackages = with pkgs; [
-    # Graphical text editor
-    kate
-  ];
-
-  system.activationScripts.installerDesktop = let
-
-    manualDesktopFile = pkgs.writeScript "nixos-manual.desktop" ''
-      [Desktop Entry]
-      Version=1.0
-      Type=Application
-      Name=NixOS Manual
-      Exec=firefox ${config.system.build.manual.manual}/share/doc/nixos/index.html
-      Icon=text-html
-    '';
-
-    # Replace default gparted desktop file with one that does "sudo gparted"
-    gpartedDesktopFile = pkgs.runCommand "gparted.desktop" {} ''
-      mkdir -p $out
-      cp ${pkgs.gparted}/share/applications/gparted.desktop $out/gparted.desktop
-      substituteInPlace $out/gparted.desktop --replace "Exec=" "Exec=sudo "
-    '';
-
-    desktopDir = "/home/live/Desktop/";
-
-  in ''
-    mkdir -p ${desktopDir}
-    chown live /home/live ${desktopDir}
-
-    ln -sfT ${manualDesktopFile} ${desktopDir + "nixos-manual.desktop"}
-    ln -sfT ${gpartedDesktopFile}/gparted.desktop ${desktopDir + "gparted.desktop"}
-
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
index 000000000000..d010f5264ffd
--- /dev/null
+++ b/nixos/modules/installer/cd-dvd/installation-cd-graphical-plasma5.nix
@@ -0,0 +1,56 @@
+# This module defines a NixOS installation CD that contains X11 and
+# KDE 5.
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
+      enableQt4Support = false;
+    };
+
+    # Enable touchpad support for many laptops.
+    synaptics.enable = true;
+  };
+
+  environment.systemPackages = with pkgs; [
+    # Graphical text editor
+    kate
+  ];
+
+  system.activationScripts.installerDesktop = let
+
+    manualDesktopFile = pkgs.writeScript "nixos-manual.desktop" ''
+      [Desktop Entry]
+      Version=1.0
+      Type=Application
+      Name=NixOS Manual
+      Exec=firefox ${config.system.build.manual.manual}/share/doc/nixos/index.html
+      Icon=text-html
+    '';
+
+    # Replace default gparted desktop file with one that does "sudo gparted"
+    gpartedDesktopFile = pkgs.runCommand "gparted.desktop" {} ''
+      mkdir -p $out
+      cp ${pkgs.gparted}/share/applications/gparted.desktop $out/gparted.desktop
+      substituteInPlace $out/gparted.desktop --replace "Exec=" "Exec=sudo "
+    '';
+
+    desktopDir = "/home/live/Desktop/";
+
+  in ''
+    mkdir -p ${desktopDir}
+    chown live /home/live ${desktopDir}
+
+    ln -sfT ${manualDesktopFile} ${desktopDir + "nixos-manual.desktop"}
+    ln -sfT ${gpartedDesktopFile}/gparted.desktop ${desktopDir + "gparted.desktop"}
+
+    ln -sfT ${pkgs.konsole}/share/applications/org.kde.konsole.desktop ${desktopDir + "org.kde.konsole.desktop"}
+  '';
+
+}
diff --git a/nixos/release-combined.nix b/nixos/release-combined.nix
index 15166203a704..1e7d4695b007 100644
--- a/nixos/release-combined.nix
+++ b/nixos/release-combined.nix
@@ -54,7 +54,7 @@ in rec {
         (all nixos.dummy)
         (all nixos.manual)
 
-        nixos.iso_graphical.x86_64-linux or []
+        nixos.iso_graphical_plasma5.x86_64-linux or []
         nixos.iso_graphical_gnome3.x86_64-linux or []
         nixos.iso_minimal.aarch64-linux or []
         nixos.iso_minimal.i686-linux or []
diff --git a/nixos/release.nix b/nixos/release.nix
index b958a5a52bb9..b3f36e76bc4a 100644
--- a/nixos/release.nix
+++ b/nixos/release.nix
@@ -149,9 +149,9 @@ in rec {
     inherit system;
   });
 
-  iso_graphical = forMatchingSystems [ "x86_64-linux" ] (system: makeIso {
-    module = ./modules/installer/cd-dvd/installation-cd-graphical-kde.nix;
-    type = "graphical";
+  iso_graphical_plasma5 = forMatchingSystems [ "x86_64-linux" ] (system: makeIso {
+    module = ./modules/installer/cd-dvd/installation-cd-graphical-plasma5.nix;
+    type = "graphical-plasma5";
     inherit system;
   });
 
