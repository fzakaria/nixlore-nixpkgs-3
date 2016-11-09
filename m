From: "Eric Sagnes" <eric.sagnes@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/8] nixos: update desktop manager usages
Date: Wed, 09 Nov 2016 02:54:46 +0000
Message-ID: <20271.patch.1521fc7cc5bd@nixpkgs.nixlore.dev>
In-Reply-To: <20271@nixpkgs.nixlore.dev>
References: <20271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20271/commits/1521fc7cc5bd8e3684df66397b27a14bd91d1a22
X-GitHub-Login: ericsagnes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/doc/manual/configuration/modularity.xml              | 2 +-
 nixos/doc/manual/configuration/x-windows.xml               | 6 +++---
 nixos/doc/manual/configuration/xfce.xml                    | 7 ++-----
 nixos/lib/testing.nix                                      | 1 -
 .../installer/cd-dvd/installation-cd-graphical-gnome.nix   | 2 +-
 .../installer/cd-dvd/installation-cd-graphical-kde.nix     | 2 +-
 nixos/modules/installer/tools/nixos-generate-config.pl     | 2 +-
 nixos/modules/profiles/graphical.nix                       | 2 +-
 nixos/release.nix                                          | 4 ++--
 nixos/tests/common/x11.nix                                 | 2 --
 nixos/tests/gnome3-gdm.nix                                 | 2 +-
 nixos/tests/gnome3.nix                                     | 2 +-
 nixos/tests/lightdm.nix                                    | 1 -
 nixos/tests/phabricator.nix                                | 2 +-
 nixos/tests/plasma5.nix                                    | 3 +--
 nixos/tests/sddm.nix                                       | 1 -
 nixos/tests/slim.nix                                       | 1 -
 nixos/tests/trac.nix                                       | 2 +-
 nixos/tests/xfce.nix                                       | 2 +-
 19 files changed, 18 insertions(+), 28 deletions(-)

diff --git a/nixos/doc/manual/configuration/modularity.xml b/nixos/doc/manual/configuration/modularity.xml
index 732e7ba1e7bd..437b0a698fa0 100644
--- a/nixos/doc/manual/configuration/modularity.xml
+++ b/nixos/doc/manual/configuration/modularity.xml
@@ -37,7 +37,7 @@ latter might look like this:
 
 { services.xserver.enable = true;
   services.xserver.displayManager.select = "sddm";
-  services.xserver.desktopManager.plasma5.enable = true;
+  services.xserver.desktopManager.select = "plasma5";
 }
 </programlisting>
 
diff --git a/nixos/doc/manual/configuration/x-windows.xml b/nixos/doc/manual/configuration/x-windows.xml
index 4c97100a00e0..f1f46aa2f89c 100644
--- a/nixos/doc/manual/configuration/x-windows.xml
+++ b/nixos/doc/manual/configuration/x-windows.xml
@@ -25,9 +25,9 @@ Otherwise, you can only log into a plain undecorated
 <command>xterm</command> window.  Thus you should pick one or more of
 the following lines:
 <programlisting>
-services.xserver.desktopManager.plasma5.enable = true;
-services.xserver.desktopManager.xfce.enable = true;
-services.xserver.desktopManager.gnome3.enable = true;
+services.xserver.desktopManager.select = [ "plasma5" ];
+services.xserver.desktopManager.select = [ "xfce" ];
+services.xserver.desktopManager.select = [ "gnome3" ];
 services.xserver.windowManager.xmonad.enable = true;
 services.xserver.windowManager.twm.enable = true;
 services.xserver.windowManager.icewm.enable = true;
diff --git a/nixos/doc/manual/configuration/xfce.xml b/nixos/doc/manual/configuration/xfce.xml
index bb9c06a96cf0..259fe2432f7d 100644
--- a/nixos/doc/manual/configuration/xfce.xml
+++ b/nixos/doc/manual/configuration/xfce.xml
@@ -9,10 +9,7 @@
     <para>
         To enable the Xfce Desktop Environment, set
         <programlisting>
-services.xserver.desktopManager = {
-    xfce.enable = true;
-    default = "xfce";
-};
+services.xserver.desktopManager.select = [ "xfce" ];
         </programlisting>
     </para>
 
@@ -55,7 +52,7 @@ services.xserver.displayManager.select = "sddm";
             <emphasis>Thunar</emphasis>
             volume support, put
             <programlisting>
-services.xserver.desktopManager.xfce.enable = true;
+services.xserver.desktopManager.select = [ "xfce" ];
             </programlisting>
             into your <emphasis>configuration.nix</emphasis>.
         </para>
diff --git a/nixos/lib/testing.nix b/nixos/lib/testing.nix
index fe90a024ef45..92bc8b26eded 100644
--- a/nixos/lib/testing.nix
+++ b/nixos/lib/testing.nix
@@ -212,7 +212,6 @@ rec {
           services.xserver.displayManager.select = "auto";
           services.xserver.windowManager.default = "icewm";
           services.xserver.windowManager.icewm.enable = true;
-          services.xserver.desktopManager.default = "none";
         };
     in
       runInMachine ({
diff --git a/nixos/modules/installer/cd-dvd/installation-cd-graphical-gnome.nix b/nixos/modules/installer/cd-dvd/installation-cd-graphical-gnome.nix
index 43136c71be3c..05a80dd88941 100644
--- a/nixos/modules/installer/cd-dvd/installation-cd-graphical-gnome.nix
+++ b/nixos/modules/installer/cd-dvd/installation-cd-graphical-gnome.nix
@@ -16,8 +16,8 @@ with lib;
       defaultUser = "root";
       autoLogin = true;
     };
+    desktopManager.select = [ "gnome3" ];
     desktopManager.gnome3 = {
-      enable = true;
       extraGSettingsOverrides = ''
         [org.gnome.desktop.background]
         show-desktop-icons=true
diff --git a/nixos/modules/installer/cd-dvd/installation-cd-graphical-kde.nix b/nixos/modules/installer/cd-dvd/installation-cd-graphical-kde.nix
index 63227d573495..177ec8b67eb4 100644
--- a/nixos/modules/installer/cd-dvd/installation-cd-graphical-kde.nix
+++ b/nixos/modules/installer/cd-dvd/installation-cd-graphical-kde.nix
@@ -18,8 +18,8 @@ with lib;
       autoLogin = true;
     };
 
+    desktopManager.select = [ "plasma5" ];
     desktopManager.plasma5 = {
-      enable = true;
       enableQt4Support = false;
     };
 
diff --git a/nixos/modules/installer/tools/nixos-generate-config.pl b/nixos/modules/installer/tools/nixos-generate-config.pl
index 17dd6bad0cda..f28efd0b537d 100644
--- a/nixos/modules/installer/tools/nixos-generate-config.pl
+++ b/nixos/modules/installer/tools/nixos-generate-config.pl
@@ -607,7 +607,7 @@ $bootLoaderConfig
 
   # Enable the KDE Desktop Environment.
   # services.xserver.displayManager.select = "sddm";
-  # services.xserver.desktopManager.plasma5.enable = true;
+  # services.xserver.desktopManager.select = [ "plasma5" ];
 
   # Define a user account. Don't forget to set a password with ‘passwd’.
   # users.extraUsers.guest = {
diff --git a/nixos/modules/profiles/graphical.nix b/nixos/modules/profiles/graphical.nix
index 4f0ed49e1b8e..6c62a85a96cc 100644
--- a/nixos/modules/profiles/graphical.nix
+++ b/nixos/modules/profiles/graphical.nix
@@ -7,7 +7,7 @@
   services.xserver = {
     enable = true;
     displayManager.select = "sddm";
-    desktopManager.plasma5.enable = true;
+    desktopManager.select = [ "plasma5" ];
     synaptics.enable = true; # for touchpad support on many laptops
   };
 
diff --git a/nixos/release.nix b/nixos/release.nix
index 531db46a6b42..ab9010d2e695 100644
--- a/nixos/release.nix
+++ b/nixos/release.nix
@@ -332,12 +332,12 @@ in rec {
     kde = makeClosure ({ pkgs, ... }:
       { services.xserver.enable = true;
         services.xserver.displayManager.select = "sddm";
-        services.xserver.desktopManager.plasma5.enable = true;
+        services.xserver.desktopManager.select = [ "plasma5" ];
       });
 
     xfce = makeClosure ({ pkgs, ... }:
       { services.xserver.enable = true;
-        services.xserver.desktopManager.xfce.enable = true;
+        services.xserver.desktopManager.select = [ "xfce" ];
       });
 
     # Linux/Apache/PostgreSQL/PHP stack.
diff --git a/nixos/tests/common/x11.nix b/nixos/tests/common/x11.nix
index a02cfa4596d1..8d952c3a366e 100644
--- a/nixos/tests/common/x11.nix
+++ b/nixos/tests/common/x11.nix
@@ -7,6 +7,4 @@
   services.xserver.windowManager.default = "icewm";
   services.xserver.windowManager.icewm.enable = true;
 
-  # Don't use a desktop manager.
-  services.xserver.desktopManager.default = "none";
 }
diff --git a/nixos/tests/gnome3-gdm.nix b/nixos/tests/gnome3-gdm.nix
index a7b9a8611738..dde177d2714b 100644
--- a/nixos/tests/gnome3-gdm.nix
+++ b/nixos/tests/gnome3-gdm.nix
@@ -18,7 +18,7 @@ import ./make-test.nix ({ pkgs, ...} : {
           user = "alice";
         };
       };
-      services.xserver.desktopManager.gnome3.enable = true;
+      services.xserver.desktopManager.select = [ "gnome3" ];
 
       virtualisation.memorySize = 512;
     };
diff --git a/nixos/tests/gnome3.nix b/nixos/tests/gnome3.nix
index 59af18252de2..8d99247dce5e 100644
--- a/nixos/tests/gnome3.nix
+++ b/nixos/tests/gnome3.nix
@@ -13,7 +13,7 @@ import ./make-test.nix ({ pkgs, ...} : {
 
       services.xserver.displayManager.select = "auto";
       services.xserver.displayManager.auto.user = "alice";
-      services.xserver.desktopManager.gnome3.enable = true;
+      services.xserver.desktopManager.select = [ "gnome3" ];
 
       virtualisation.memorySize = 512;
     };
diff --git a/nixos/tests/lightdm.nix b/nixos/tests/lightdm.nix
index aa6c9d3be6bd..a9c965b8574f 100644
--- a/nixos/tests/lightdm.nix
+++ b/nixos/tests/lightdm.nix
@@ -10,7 +10,6 @@ import ./make-test.nix ({ pkgs, ...} : {
     services.xserver.displayManager.select = "lightdm";
     services.xserver.windowManager.default = "icewm";
     services.xserver.windowManager.icewm.enable = true;
-    services.xserver.desktopManager.default = "none";
   };
 
   enableOCR = true;
diff --git a/nixos/tests/phabricator.nix b/nixos/tests/phabricator.nix
index fdc39393faea..a316602506b9 100644
--- a/nixos/tests/phabricator.nix
+++ b/nixos/tests/phabricator.nix
@@ -54,7 +54,7 @@ import ./make-test.nix ({ pkgs, ... }: {
     client =
       { config, pkgs, ... }:
       { imports = [ ./common/x11.nix ];
-        services.xserver.desktopManager.plasma5.enable = true;
+        services.xserver.desktopManager.select = [ "plasma5" ];
       };
   };
 
diff --git a/nixos/tests/plasma5.nix b/nixos/tests/plasma5.nix
index 8dd21790d9fe..85691b97130f 100644
--- a/nixos/tests/plasma5.nix
+++ b/nixos/tests/plasma5.nix
@@ -10,8 +10,7 @@ import ./make-test.nix ({ pkgs, ...} :
     imports = [ ./common/user-account.nix ];
     services.xserver.enable = true;
     services.xserver.displayManager.select = "sddm";
-    services.xserver.desktopManager.plasma5.enable = true;
-    services.xserver.desktopManager.default = "plasma5";
+    services.xserver.desktopManager.select = [ "plasma5" ];
     virtualisation.memorySize = 1024;
 
     # fontconfig-penultimate-0.3.3 -> 0.3.4 broke OCR apparently, but no idea why.
diff --git a/nixos/tests/sddm.nix b/nixos/tests/sddm.nix
index 15dfd51e97bb..197f3242d424 100644
--- a/nixos/tests/sddm.nix
+++ b/nixos/tests/sddm.nix
@@ -15,7 +15,6 @@ let
         services.xserver.displayManager.select = "sddm";
         services.xserver.windowManager.default = "icewm";
         services.xserver.windowManager.icewm.enable = true;
-        services.xserver.desktopManager.default = "none";
       };
 
       enableOCR = true;
diff --git a/nixos/tests/slim.nix b/nixos/tests/slim.nix
index e8eaa015686a..1fb98ddcc9ee 100644
--- a/nixos/tests/slim.nix
+++ b/nixos/tests/slim.nix
@@ -10,7 +10,6 @@ import ./make-test.nix ({ pkgs, ...} : {
     services.xserver.enable = true;
     services.xserver.windowManager.default = "icewm";
     services.xserver.windowManager.icewm.enable = true;
-    services.xserver.desktopManager.default = "none";
     services.xserver.displayManager.select = "slim";
     services.xserver.displayManager.slim = {
       # Use a custom theme in order to get best OCR results
diff --git a/nixos/tests/trac.nix b/nixos/tests/trac.nix
index d426bbde68d2..d60b555cdfb9 100644
--- a/nixos/tests/trac.nix
+++ b/nixos/tests/trac.nix
@@ -45,7 +45,7 @@ import ./make-test.nix ({ pkgs, ... }: {
     client =
       { config, pkgs, ... }:
       { imports = [ ./common/x11.nix ];
-        services.xserver.desktopManager.plasma5.enable = true;
+        services.xserver.desktopManager.select = [ "plasma5" ];
       };
   };
 
diff --git a/nixos/tests/xfce.nix b/nixos/tests/xfce.nix
index 51fe8c5eb8dd..162d99bb4d3c 100644
--- a/nixos/tests/xfce.nix
+++ b/nixos/tests/xfce.nix
@@ -14,7 +14,7 @@ import ./make-test.nix ({ pkgs, ...} : {
       services.xserver.displayManager.select = "auto";
       services.xserver.displayManager.auto.user = "alice";
 
-      services.xserver.desktopManager.xfce.enable = true;
+      services.xserver.desktopManager.select = [ "xfce" ];
 
       environment.systemPackages = [ pkgs.xorg.xmessage ];
     };
