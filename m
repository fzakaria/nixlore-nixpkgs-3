From: "Piotr Bogdan" <ppbogdan@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/lightdm-gtk-greeter: make cursor theme settings optional
Date: Tue, 27 Feb 2018 15:42:27 +0000
Message-ID: <35881.patch.f9cf41488825@nixpkgs.nixlore.dev>
In-Reply-To: <35881@nixpkgs.nixlore.dev>
References: <35881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35881/commits/f9cf414888252d6aac79430fa8acc28b28574508
X-GitHub-Login: pbogdan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../display-managers/lightdm-greeters/gtk.nix | 26 +++++++++++++------
 1 file changed, 18 insertions(+), 8 deletions(-)

diff --git a/nixos/modules/services/x11/display-managers/lightdm-greeters/gtk.nix b/nixos/modules/services/x11/display-managers/lightdm-greeters/gtk.nix
index ab6391445b3c..ce2dcf8664d9 100644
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
@@ -46,8 +46,12 @@ let
     [greeter]
     theme-name = ${cfg.theme.name}
     icon-theme-name = ${cfg.iconTheme.name}
+    ${lib.optionalString (cfg.cursorTheme.name != null) ''
     cursor-theme-name = ${cfg.cursorTheme.name}
+    ''}
+    ${lib.optionalString (cfg.cursorTheme.size != null) ''
     cursor-theme-size = ${toString cfg.cursorTheme.size}
+    ''}
     background = ${ldmcfg.background}
     ${optionalString (cfg.clock-format != null) "clock-format = ${cfg.clock-format}"}
     ${optionalString (cfg.indicators != null) "indicators = ${concatStringsSep ";" cfg.indicators}"}
@@ -142,25 +146,24 @@ in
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
@@ -181,6 +184,13 @@ in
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
