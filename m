From: "Maxwell Clarke" <maxeonyx@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/plymouth: Fix watermark.png not showing.
Date: Wed, 30 Dec 2026 16:48:55 +0000
Message-ID: <609496.patch.16f5658d9fc1@nixpkgs.nixlore.dev>
In-Reply-To: <609496@nixpkgs.nixlore.dev>
References: <609496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609496/commits/16f5658d9fc110408ca20b27786bce4ab88008f4
X-GitHub-Login: jokesper
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In the default bgrt theme, the bgrt.plymouth file in the root filesystem was unpatched,
referencing ImageDir=`pkgs.plymouth`/themes/spinner instead of `plymouthLogos`/spinner.
This should have been fine as the file was correct in the initrd, however plymouth
clearly isn't finding the watermark.png from the initrd.

This fixes the immediate issue, however.
---
 nixos/modules/system/boot/plymouth.nix | 52 +++++++++++++-------------
 1 file changed, 27 insertions(+), 25 deletions(-)

diff --git a/nixos/modules/system/boot/plymouth.nix b/nixos/modules/system/boot/plymouth.nix
index 79ae53c49c9a..83236cecf227 100644
--- a/nixos/modules/system/boot/plymouth.nix
+++ b/nixos/modules/system/boot/plymouth.nix
@@ -56,7 +56,7 @@ let
   '';
 
   themesEnv = pkgs.buildEnv {
-    name = "plymouth-themes";
+    name = "plymouth-with-themes";
     paths = [
       cfg.package
       plymouthLogos
@@ -64,6 +64,30 @@ let
     ++ cfg.themePackages;
   };
 
+  plymouthThemes = pkgs.runCommand "plymouth-themes" { } (
+    checkIfThemeExists
+    + ''
+      mkdir -p $out/${cfg.theme}
+      cp -r ${themesEnv}/share/plymouth/themes/${cfg.theme}/* $out/${cfg.theme}
+      # Copy more themes if the theme depends on others
+      for theme in $(grep -hRo '/share/plymouth/themes/.*$' $out | xargs -n1 basename); do
+          if [[ -d "${themesEnv}/share/plymouth/themes/$theme" ]]; then
+              if [[ ! -d "$out/$theme" ]]; then
+                echo "Adding dependent theme: $theme"
+                mkdir -p "$out/$theme"
+                cp -r "${themesEnv}/share/plymouth/themes/$theme"/* "$out/$theme"
+              fi
+          else
+            echo "Missing theme dependency: $theme"
+          fi
+      done
+      # Fixup references
+      for theme in $out/*/*.plymouth; do
+        sed -i "s,${builtins.storeDir}/.*/share/plymouth/themes,$out," "$theme"
+      done
+    ''
+  );
+
   configFile = pkgs.writeText "plymouthd.conf" ''
     [Daemon]
     ShowDelay=${toString cfg.showDelay}
@@ -197,7 +221,7 @@ in
     environment.etc."plymouth/plymouthd.defaults".source =
       "${cfg.package}/share/plymouth/plymouthd.defaults";
     environment.etc."plymouth/logo.png".source = cfg.logo;
-    environment.etc."plymouth/themes".source = "${themesEnv}/share/plymouth/themes";
+    environment.etc."plymouth/themes".source = plymouthThemes;
     # XXX: Needed because we supply a different set of plugins in initrd.
     environment.etc."plymouth/plugins".source = "${cfg.package}/lib/plymouth";
 
@@ -257,29 +281,7 @@ in
             rm $out/renderers/x11.so
           ''
         );
-        "/etc/plymouth/themes".source = pkgs.runCommand "plymouth-initrd-themes" { } (
-          checkIfThemeExists
-          + ''
-            mkdir -p $out/${cfg.theme}
-            cp -r ${themesEnv}/share/plymouth/themes/${cfg.theme}/* $out/${cfg.theme}
-            # Copy more themes if the theme depends on others
-            for theme in $(grep -hRo '/share/plymouth/themes/.*$' $out | xargs -n1 basename); do
-                if [[ -d "${themesEnv}/share/plymouth/themes/$theme" ]]; then
-                    if [[ ! -d "$out/$theme" ]]; then
-                      echo "Adding dependent theme: $theme"
-                      mkdir -p "$out/$theme"
-                      cp -r "${themesEnv}/share/plymouth/themes/$theme"/* "$out/$theme"
-                    fi
-                else
-                  echo "Missing theme dependency: $theme"
-                fi
-            done
-            # Fixup references
-            for theme in $out/*/*.plymouth; do
-              sed -i "s,${builtins.storeDir}/.*/share/plymouth/themes,$out," "$theme"
-            done
-          ''
-        );
+        "/etc/plymouth/themes".source = plymouthThemes;
 
         # Fonts
         "/etc/plymouth/fonts".source = pkgs.runCommand "plymouth-initrd-fonts" { } ''
