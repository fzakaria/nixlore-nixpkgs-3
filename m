From: "gnidorah" <gnidorah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] nixos/qt: support theming qt4
Date: Sun, 23 Feb 2020 05:11:01 +0000
Message-ID: <80866.patch.7a4b102b8ae4@nixpkgs.nixlore.dev>
In-Reply-To: <80866@nixpkgs.nixlore.dev>
References: <80866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80866/commits/7a4b102b8ae4015bb6c2512851bd54353c8fad78
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/config/qt.nix | 21 ++++++++++++++++++++-
 1 file changed, 20 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/config/qt.nix b/nixos/modules/config/qt.nix
index 9cc84c00a02f..4e79d2273ce4 100644
--- a/nixos/modules/config/qt.nix
+++ b/nixos/modules/config/qt.nix
@@ -30,6 +30,12 @@ let
     optionalAttrs (cfg.iconTheme != null)
       { Theme = cfg.iconTheme.name; };
 
+  qt =
+    optionalAttrs (cfg.font != null)
+      { font = ''"${cfg.font.name}"''; }
+    //
+      { style = "GTK+"; };
+
   fontType = types.submodule {
     options = {
       package = mkOption {
@@ -167,6 +173,14 @@ in
 
       enable = mkEnableOption "Qt theming configuration";
 
+      qt4 = mkOption {
+        type = types.bool;
+        default = true;
+        description = ''
+          Whether to enable theming for obsolete Qt4 engine.
+        '';
+      };
+
       platformTheme = mkOption {
         type = types.enum (attrNames platforms);
         example = head (attrNames platforms);
@@ -226,7 +240,12 @@ in
 
     environment.variables = attrByPath [ cfg.platformTheme "environment" "variables" ] {} platforms;
 
-    environment.etc = attrByPath [ cfg.platformTheme "environment" "etc" ] {} platforms;
+    environment.etc = attrByPath [ cfg.platformTheme "environment" "etc" ] {} platforms // {
+      "xdg/Trolltech.conf".text =
+        toQtIni {
+          Qt = qt;
+        };
+    };
 
     environment.systemPackages = attrByPath [ cfg.platformTheme "environment" "systemPackages" ] [] platforms
       ++ optionalPackage cfg.font
