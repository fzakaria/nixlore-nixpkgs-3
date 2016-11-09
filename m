From: "Eric Sagnes" <eric.sagnes@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/8] nixos: update display manager usages
Date: Wed, 09 Nov 2016 02:54:44 +0000
Message-ID: <20271.patch.d3db9bc30047@nixpkgs.nixlore.dev>
In-Reply-To: <20271@nixpkgs.nixlore.dev>
References: <20271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20271/commits/d3db9bc30047436dbf22afea975c6ccb8e667a0a
X-GitHub-Login: ericsagnes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/doc/manual/configuration/modularity.xml                 | 2 +-
 nixos/doc/manual/configuration/x-windows.xml                  | 4 ++--
 nixos/doc/manual/configuration/xfce.xml                       | 2 +-
 nixos/lib/testing.nix                                         | 3 +--
 .../installer/cd-dvd/installation-cd-graphical-gnome.nix      | 2 +-
 nixos/modules/installer/tools/nixos-generate-config.pl        | 2 +-
 nixos/modules/profiles/graphical.nix                          | 2 +-
 nixos/modules/services/x11/terminal-server.nix                | 2 +-
 nixos/release.nix                                             | 2 +-
 nixos/tests/common/x11.nix                                    | 2 +-
 nixos/tests/gnome3-gdm.nix                                    | 3 +--
 nixos/tests/gnome3.nix                                        | 2 +-
 nixos/tests/lightdm.nix                                       | 2 +-
 nixos/tests/plasma5.nix                                       | 2 +-
 nixos/tests/sddm.nix                                          | 4 ++--
 nixos/tests/slim.nix                                          | 3 +--
 nixos/tests/xfce.nix                                          | 2 +-
 17 files changed, 19 insertions(+), 22 deletions(-)

diff --git a/nixos/doc/manual/configuration/modularity.xml b/nixos/doc/manual/configuration/modularity.xml
index 5420c7f88385..732e7ba1e7bd 100644
--- a/nixos/doc/manual/configuration/modularity.xml
+++ b/nixos/doc/manual/configuration/modularity.xml
@@ -36,7 +36,7 @@ latter might look like this:
 { config, pkgs, ... }:
 
 { services.xserver.enable = true;
-  services.xserver.displayManager.sddm.enable = true;
+  services.xserver.displayManager.select = "sddm";
   services.xserver.desktopManager.plasma5.enable = true;
 }
 </programlisting>
diff --git a/nixos/doc/manual/configuration/x-windows.xml b/nixos/doc/manual/configuration/x-windows.xml
index 4a73695e0942..4c97100a00e0 100644
--- a/nixos/doc/manual/configuration/x-windows.xml
+++ b/nixos/doc/manual/configuration/x-windows.xml
@@ -40,8 +40,8 @@ program that provides a graphical login prompt and manages the X
 server) is SLiM. You can select an alternative one by picking one
 of the following lines:
 <programlisting>
-services.xserver.displayManager.sddm.enable = true;
-services.xserver.displayManager.lightdm.enable = true;
+services.xserver.displayManager.select = "sddm";
+services.xserver.displayManager.select = "lightdm";
 </programlisting>
 </para>
 
diff --git a/nixos/doc/manual/configuration/xfce.xml b/nixos/doc/manual/configuration/xfce.xml
index 21c7a85e19cc..bb9c06a96cf0 100644
--- a/nixos/doc/manual/configuration/xfce.xml
+++ b/nixos/doc/manual/configuration/xfce.xml
@@ -43,7 +43,7 @@ services.compton = {
         You can, for example, select KDE’s
         <command>sddm</command> instead:
         <programlisting>
-services.xserver.displayManager.sddm.enable = true;
+services.xserver.displayManager.select = "sddm";
         </programlisting>
     </para>
 
diff --git a/nixos/lib/testing.nix b/nixos/lib/testing.nix
index 58c447c76db6..fe90a024ef45 100644
--- a/nixos/lib/testing.nix
+++ b/nixos/lib/testing.nix
@@ -209,8 +209,7 @@ rec {
           inherit require;
           virtualisation.memorySize = 1024;
           services.xserver.enable = true;
-          services.xserver.displayManager.slim.enable = false;
-          services.xserver.displayManager.auto.enable = true;
+          services.xserver.displayManager.select = "auto";
           services.xserver.windowManager.default = "icewm";
           services.xserver.windowManager.icewm.enable = true;
           services.xserver.desktopManager.default = "none";
diff --git a/nixos/modules/installer/cd-dvd/installation-cd-graphical-gnome.nix b/nixos/modules/installer/cd-dvd/installation-cd-graphical-gnome.nix
index 5725938465f5..43136c71be3c 100644
--- a/nixos/modules/installer/cd-dvd/installation-cd-graphical-gnome.nix
+++ b/nixos/modules/installer/cd-dvd/installation-cd-graphical-gnome.nix
@@ -11,8 +11,8 @@ with lib;
   services.xserver = {
     enable = true;
     # GDM doesn't start in virtual machines with ISO
+    displayManager.select = "slim";
     displayManager.slim = {
-      enable = true;
       defaultUser = "root";
       autoLogin = true;
     };
diff --git a/nixos/modules/installer/tools/nixos-generate-config.pl b/nixos/modules/installer/tools/nixos-generate-config.pl
index 29b447912e70..17dd6bad0cda 100644
--- a/nixos/modules/installer/tools/nixos-generate-config.pl
+++ b/nixos/modules/installer/tools/nixos-generate-config.pl
@@ -606,7 +606,7 @@ $bootLoaderConfig
   # services.xserver.xkbOptions = "eurosign:e";
 
   # Enable the KDE Desktop Environment.
-  # services.xserver.displayManager.sddm.enable = true;
+  # services.xserver.displayManager.select = "sddm";
   # services.xserver.desktopManager.plasma5.enable = true;
 
   # Define a user account. Don't forget to set a password with ‘passwd’.
diff --git a/nixos/modules/profiles/graphical.nix b/nixos/modules/profiles/graphical.nix
index e23375375188..4f0ed49e1b8e 100644
--- a/nixos/modules/profiles/graphical.nix
+++ b/nixos/modules/profiles/graphical.nix
@@ -6,7 +6,7 @@
 {
   services.xserver = {
     enable = true;
-    displayManager.sddm.enable = true;
+    displayManager.select = "sddm";
     desktopManager.plasma5.enable = true;
     synaptics.enable = true; # for touchpad support on many laptops
   };
diff --git a/nixos/modules/services/x11/terminal-server.nix b/nixos/modules/services/x11/terminal-server.nix
index 09a7f386876f..ab5f0cda8f18 100644
--- a/nixos/modules/services/x11/terminal-server.nix
+++ b/nixos/modules/services/x11/terminal-server.nix
@@ -17,7 +17,7 @@ with lib;
     services.xserver.videoDrivers = [];
 
     # Enable GDM.  Any display manager will do as long as it supports XDMCP.
-    services.xserver.displayManager.gdm.enable = true;
+    services.xserver.displayManager.select = "gdm";
 
     systemd.sockets.terminal-server =
       { description = "Terminal Server Socket";
diff --git a/nixos/release.nix b/nixos/release.nix
index 54c2a963e699..531db46a6b42 100644
--- a/nixos/release.nix
+++ b/nixos/release.nix
@@ -331,7 +331,7 @@ in rec {
 
     kde = makeClosure ({ pkgs, ... }:
       { services.xserver.enable = true;
-        services.xserver.displayManager.sddm.enable = true;
+        services.xserver.displayManager.select = "sddm";
         services.xserver.desktopManager.plasma5.enable = true;
       });
 
diff --git a/nixos/tests/common/x11.nix b/nixos/tests/common/x11.nix
index c5a7c165d126..a02cfa4596d1 100644
--- a/nixos/tests/common/x11.nix
+++ b/nixos/tests/common/x11.nix
@@ -1,7 +1,7 @@
 { services.xserver.enable = true;
 
   # Automatically log in.
-  services.xserver.displayManager.auto.enable = true;
+  services.xserver.displayManager.select = "auto";
 
   # Use IceWM as the window manager.
   services.xserver.windowManager.default = "icewm";
diff --git a/nixos/tests/gnome3-gdm.nix b/nixos/tests/gnome3-gdm.nix
index 2c9c745021af..a7b9a8611738 100644
--- a/nixos/tests/gnome3-gdm.nix
+++ b/nixos/tests/gnome3-gdm.nix
@@ -11,9 +11,8 @@ import ./make-test.nix ({ pkgs, ...} : {
 
       services.xserver.enable = true;
 
-      services.xserver.displayManager.slim.enable = false;
+      services.xserver.displayManager.select = "gdm";
       services.xserver.displayManager.gdm = {
-        enable = true;
         autoLogin = {
           enable = true;
           user = "alice";
diff --git a/nixos/tests/gnome3.nix b/nixos/tests/gnome3.nix
index 4787d42d695a..59af18252de2 100644
--- a/nixos/tests/gnome3.nix
+++ b/nixos/tests/gnome3.nix
@@ -11,7 +11,7 @@ import ./make-test.nix ({ pkgs, ...} : {
 
       services.xserver.enable = true;
 
-      services.xserver.displayManager.auto.enable = true;
+      services.xserver.displayManager.select = "auto";
       services.xserver.displayManager.auto.user = "alice";
       services.xserver.desktopManager.gnome3.enable = true;
 
diff --git a/nixos/tests/lightdm.nix b/nixos/tests/lightdm.nix
index 97ec79406b88..aa6c9d3be6bd 100644
--- a/nixos/tests/lightdm.nix
+++ b/nixos/tests/lightdm.nix
@@ -7,7 +7,7 @@ import ./make-test.nix ({ pkgs, ...} : {
   machine = { lib, ... }: {
     imports = [ ./common/user-account.nix ];
     services.xserver.enable = true;
-    services.xserver.displayManager.lightdm.enable = true;
+    services.xserver.displayManager.select = "lightdm";
     services.xserver.windowManager.default = "icewm";
     services.xserver.windowManager.icewm.enable = true;
     services.xserver.desktopManager.default = "none";
diff --git a/nixos/tests/plasma5.nix b/nixos/tests/plasma5.nix
index f97544b5ea52..8dd21790d9fe 100644
--- a/nixos/tests/plasma5.nix
+++ b/nixos/tests/plasma5.nix
@@ -9,7 +9,7 @@ import ./make-test.nix ({ pkgs, ...} :
   machine = { lib, ... }: {
     imports = [ ./common/user-account.nix ];
     services.xserver.enable = true;
-    services.xserver.displayManager.sddm.enable = true;
+    services.xserver.displayManager.select = "sddm";
     services.xserver.desktopManager.plasma5.enable = true;
     services.xserver.desktopManager.default = "plasma5";
     virtualisation.memorySize = 1024;
diff --git a/nixos/tests/sddm.nix b/nixos/tests/sddm.nix
index 82be9bc1d727..15dfd51e97bb 100644
--- a/nixos/tests/sddm.nix
+++ b/nixos/tests/sddm.nix
@@ -12,7 +12,7 @@ let
       machine = { lib, ... }: {
         imports = [ ./common/user-account.nix ];
         services.xserver.enable = true;
-        services.xserver.displayManager.sddm.enable = true;
+        services.xserver.displayManager.select = "sddm";
         services.xserver.windowManager.default = "icewm";
         services.xserver.windowManager.icewm.enable = true;
         services.xserver.desktopManager.default = "none";
@@ -42,8 +42,8 @@ let
       machine = { lib, ... }: {
         imports = [ ./common/user-account.nix ];
         services.xserver.enable = true;
+        services.xserver.displayManager.select = "sddm";
         services.xserver.displayManager.sddm = {
-          enable = true;
           autoLogin = {
             enable = true;
             user = "alice";
diff --git a/nixos/tests/slim.nix b/nixos/tests/slim.nix
index 7b939d836381..e8eaa015686a 100644
--- a/nixos/tests/slim.nix
+++ b/nixos/tests/slim.nix
@@ -11,9 +11,8 @@ import ./make-test.nix ({ pkgs, ...} : {
     services.xserver.windowManager.default = "icewm";
     services.xserver.windowManager.icewm.enable = true;
     services.xserver.desktopManager.default = "none";
+    services.xserver.displayManager.select = "slim";
     services.xserver.displayManager.slim = {
-      enable = true;
-
       # Use a custom theme in order to get best OCR results
       theme = pkgs.runCommand "slim-theme-ocr" {
         nativeBuildInputs = [ pkgs.imagemagick ];
diff --git a/nixos/tests/xfce.nix b/nixos/tests/xfce.nix
index c8b18f122658..51fe8c5eb8dd 100644
--- a/nixos/tests/xfce.nix
+++ b/nixos/tests/xfce.nix
@@ -11,7 +11,7 @@ import ./make-test.nix ({ pkgs, ...} : {
 
       services.xserver.enable = true;
 
-      services.xserver.displayManager.auto.enable = true;
+      services.xserver.displayManager.select = "auto";
       services.xserver.displayManager.auto.user = "alice";
 
       services.xserver.desktopManager.xfce.enable = true;
