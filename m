From: "Timo Meijer" <timo.meijer@live.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] lightdm-gtk-greeter module: Add configuration options for theme and iconTheme
Date: Sat, 28 Nov 2015 22:28:34 +0000
Message-ID: <11336.patch.a621fd76c2fa@nixpkgs.nixlore.dev>
In-Reply-To: <11336@nixpkgs.nixlore.dev>
References: <11336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11336/commits/a621fd76c2fa6d8ffaab70ee7d10aaee02597cfc
X-GitHub-Login: TimoMeijer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../display-managers/lightdm-greeters/gtk.nix | 50 +++++++++++++++++--
 1 file changed, 46 insertions(+), 4 deletions(-)

diff --git a/nixos/modules/services/x11/display-managers/lightdm-greeters/gtk.nix b/nixos/modules/services/x11/display-managers/lightdm-greeters/gtk.nix
index 10a7c535c25b..bea443aa9c42 100644
--- a/nixos/modules/services/x11/display-managers/lightdm-greeters/gtk.nix
+++ b/nixos/modules/services/x11/display-managers/lightdm-greeters/gtk.nix
@@ -10,8 +10,8 @@ let
 
   inherit (pkgs) stdenv lightdm writeScript writeText;
 
-  theme = pkgs.gnome3.gnome_themes_standard;
-  icons = pkgs.gnome3.defaultIconTheme;
+  theme = cfg.theme.package;
+  icons = cfg.iconTheme.package;
 
   # The default greeter provided with this expression is the GTK greeter.
   # Again, we need a few things in the environment for the greeter to run with
@@ -45,14 +45,15 @@ let
   gtkGreeterConf = writeText "lightdm-gtk-greeter.conf"
     ''
     [greeter]
-    theme-name = Adwaita
-    icon-theme-name = Adwaita
+    theme-name = ${cfg.theme.name}
+    icon-theme-name = ${cfg.iconTheme.name}
     background = ${ldmcfg.background}
     '';
 
 in
 {
   options = {
+
     services.xserver.displayManager.lightdm.greeters.gtk = {
 
       enable = mkOption {
@@ -63,7 +64,48 @@ in
         '';
       };
 
+      theme = {
+
+        package = mkOption {
+          type = types.path;
+          default = pkgs.gnome3.gnome_themes_standard;
+          description = ''
+            The package path that contains the theme given in the name option.
+          '';
+        };
+
+        name = mkOption {
+          type = types.str;
+          default = "Adwaita";
+          description = ''
+            Name of the theme to use for the lightdm-gtk-greeter.
+          '';
+        };
+
+      };
+
+      iconTheme = {
+
+        package = mkOption {
+          type = types.path;
+          default = pkgs.gnome3.defaultIconTheme;
+          description = ''
+            The package path that contains the icon theme given in the name option.
+          '';
+        };
+
+        name = mkOption {
+          type = types.str;
+          default = "Adwaita";
+          description = ''
+            Name of the icon theme to use for the lightdm-gtk-greeter.
+          '';
+        };
+
+      };
+
     };
+
   };
 
   config = mkIf cfg.enable {
