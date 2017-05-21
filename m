From: "Piotr Bogdan" <ppbogdan@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Make the new settings optional.
Date: Sun, 21 May 2017 18:10:12 +0000
Message-ID: <25974.patch.ed839637f561@nixpkgs.nixlore.dev>
In-Reply-To: <25974@nixpkgs.nixlore.dev>
References: <25974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25974/commits/ed839637f5610804ebcee1e23533bfdb81ec8270
X-GitHub-Login: pbogdan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../display-managers/lightdm-greeters/gtk.nix | 28 +++++++++++++------
 1 file changed, 19 insertions(+), 9 deletions(-)

diff --git a/nixos/modules/services/x11/display-managers/lightdm-greeters/gtk.nix b/nixos/modules/services/x11/display-managers/lightdm-greeters/gtk.nix
index 402be9dff952..aea9a335d32e 100644
--- a/nixos/modules/services/x11/display-managers/lightdm-greeters/gtk.nix
+++ b/nixos/modules/services/x11/display-managers/lightdm-greeters/gtk.nix
@@ -30,7 +30,7 @@ let
         --set GTK_DATA_PREFIX "${theme}" \
         --set XDG_DATA_DIRS "${theme}/share:${icons}/share" \
         --set XDG_CONFIG_HOME "${theme}/share" \
-        --set XCURSOR_PATH "${cursors}/share/icons"
+        ${lib.optionalString (cursors != null) ''--set XCURSOR_PATH ${cursors}/share/icons''}
 
       cat - > $out/lightdm-gtk-greeter.desktop << EOF
       [Desktop Entry]
@@ -46,9 +46,13 @@ let
     [greeter]
     theme-name = ${cfg.theme.name}
     icon-theme-name = ${cfg.iconTheme.name}
+    background = ${ldmcfg.background}
+    ${lib.optionalString (cfg.cursorTheme.name != null) ''
     cursor-theme-name = ${cfg.cursorTheme.name}
+    ''}
+    ${lib.optionalString (cfg.cursorTheme.size != null) ''
     cursor-theme-size = ${toString cfg.cursorTheme.size}
-    background = ${ldmcfg.background}
+    ''}
     ${cfg.extraConfig}
     '';
 
@@ -111,25 +115,24 @@ in
       cursorTheme = {
 
         package = mkOption {
-          type = types.package;
-          default = pkgs.gnome3.defaultIconTheme;
-          defaultText = "pkgs.gnome3.defaultCursorTheme";
+          type = types.nullOr types.package;
+          default = null;
           description = ''
             The package path that contains the cursor theme given in the name option.
           '';
         };
 
         name = mkOption {
-          type = types.str;
-          default = "Adwaita";
+          type = types.nullOr types.str;
+          default = null;
           description = ''
             Name of the cursor theme to use for the lightdm-gtk-greeter.
           '';
         };
 
         size = mkOption {
-          type = types.int;
-          default = 32;
+          type = types.nullOr types.int;
+          default = null;
           description = ''
             Size of the cursor theme to use for the lightdm-gtk-greeter.
           '';
@@ -151,6 +154,13 @@ in
   };
 
   config = mkIf (ldmcfg.enable && cfg.enable) {
+    assertions = [
+      { assertion = cfg.cursorTheme.name != null
+          -> cfg.cursorTheme.package != null;
+        message  =
+          "Using cfg.cursorTheme.name requires cfg.cursorTheme.package to be set.";
+      }
+    ];
 
     services.xserver.displayManager.lightdm.greeter = mkDefault {
       package = wrappedGtkGreeter;
