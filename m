From: "Nikolay Amiantov" <ab@fmap.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/12] input-method module: use libraries.packages
Date: Wed, 31 May 2017 20:23:55 +0000
Message-ID: <26287.patch.388a94200d4f@nixpkgs.nixlore.dev>
In-Reply-To: <26287@nixpkgs.nixlore.dev>
References: <26287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26287/commits/388a94200d4fc3a97b5339c933c8b8cfd803a94d
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`i18n.inputMethod.{ibus,fcitx}.engines` are now a function.
---
 nixos/modules/i18n/input-method/default.nix | 21 +++++++++++----------
 nixos/modules/i18n/input-method/fcitx.nix   | 20 ++++++++++----------
 nixos/modules/i18n/input-method/ibus.nix    | 20 ++++++++++----------
 nixos/modules/i18n/input-method/nabi.nix    |  4 ++--
 nixos/modules/i18n/input-method/uim.nix     |  4 ++--
 5 files changed, 35 insertions(+), 34 deletions(-)

diff --git a/nixos/modules/i18n/input-method/default.nix b/nixos/modules/i18n/input-method/default.nix
index 7ed4a584d646..1de90cb09a05 100644
--- a/nixos/modules/i18n/input-method/default.nix
+++ b/nixos/modules/i18n/input-method/default.nix
@@ -1,27 +1,27 @@
-{ config, pkgs, lib, ... }:
+{ config, pkgs, pkgs_multiarch, lib, ... }:
 
 with lib;
 let
   cfg = config.i18n.inputMethod;
 
-  gtk2_cache = pkgs.runCommand "gtk2-immodule.cache"
+  gtk2_cache = system: pkgs.runCommand "gtk2-immodule.cache"
     { preferLocalBuild = true;
       allowSubstitutes = false;
-      buildInputs = [ pkgs.gtk2 cfg.package ];
+      buildInputs = map (x: x.${system}) [ pkgs_multiarch.gtk2 cfg.package ];
     }
     ''
       mkdir -p $out/etc/gtk-2.0/
-      GTK_PATH=${cfg.package}/lib/gtk-2.0/ gtk-query-immodules-2.0 > $out/etc/gtk-2.0/immodules.cache
+      GTK_PATH=${cfg.package.${system}}/lib/gtk-2.0 gtk-query-immodules-2.0 > $out/etc/gtk-2.0/immodules-${system}.cache
     '';
 
-  gtk3_cache = pkgs.runCommand "gtk3-immodule.cache"
+  gtk3_cache = system: pkgs.runCommand "gtk3-immodule.cache"
     { preferLocalBuild = true;
       allowSubstitutes = false;
-      buildInputs = [ pkgs.gtk3 cfg.package ];
+      buildInputs = map (x: x.${system}) [ pkgs_multiarch.gtk3 cfg.package ];
     }
     ''
       mkdir -p $out/etc/gtk-3.0/
-      GTK_PATH=${cfg.package}/lib/gtk-3.0/ gtk-query-immodules-3.0 > $out/etc/gtk-3.0/immodules.cache
+      GTK_PATH=${cfg.package.${system}}/lib/gtk-3.0 gtk-query-immodules-3.0 > $out/etc/gtk-3.0/immodules-${system}.cache
     '';
 
 in
@@ -50,17 +50,18 @@ in
 
       package = mkOption {
         internal = true;
-        type     = types.path;
+        type     = types.attrsOf types.package;
         default  = null;
         description = ''
-          The input method method package.
+          The input method method package function.
         '';
       };
     };
   };
 
   config = mkIf (cfg.enabled != null) {
-    environment.systemPackages = [ cfg.package gtk2_cache gtk3_cache ];
+    environment.systemPackages = [ cfg.package.${pkgs.stdenv.system} ];
+    libraries.packages = map (cache: mapAttrs (system: stdenv: cache system) pkgs_multiarch.stdenv) [ gtk2_cache gtk3_cache ];
   };
 
   meta = {
diff --git a/nixos/modules/i18n/input-method/fcitx.nix b/nixos/modules/i18n/input-method/fcitx.nix
index 440f13b41522..b780aac9f3bc 100644
--- a/nixos/modules/i18n/input-method/fcitx.nix
+++ b/nixos/modules/i18n/input-method/fcitx.nix
@@ -1,23 +1,23 @@
-{ config, pkgs, lib, ... }:
+{ config, pkgs, pkgs_multiarch, lib, ... }:
 
 with lib;
 
 let
   cfg = config.i18n.inputMethod.fcitx;
-  fcitxPackage = pkgs.fcitx.override { plugins = cfg.engines; };
-  fcitxEngine = types.package // {
-    name  = "fcitx-engine";
-    check = x: (lib.types.package.check x) && (attrByPath ["meta" "isFcitxEngine"] false x);
-  };
+  fcitxPackage = system: pkgs_multiarch.fcitx.${system}.override { plugins = map (es: es.${system}) cfg.engines; };
+  fcitxEngines = types.listOf (types.attrsOf (types.package // {
+    name  = "fcitxEngine";
+    check = x: attrByPath ["meta" "isFcitxEngine"] false x;
+  }));
 in
 {
   options = {
 
     i18n.inputMethod.fcitx = {
       engines = mkOption {
-        type    = with types; listOf fcitxEngine;
+        type    = fcitxEngines;
         default = [];
-        example = literalExample "with pkgs.fcitx-engines; [ mozc hangul ]";
+        example = literalExample "with pkgs_multiarch.fcitx-engines; [ mozc hangul ]";
         description =
           let
             enginesDrv = filterAttrs (const isDerivation) pkgs.fcitx-engines;
@@ -31,13 +31,13 @@ in
   };
 
   config = mkIf (config.i18n.inputMethod.enabled == "fcitx") {
-    i18n.inputMethod.package = fcitxPackage;
+    i18n.inputMethod.package = mapAttrs (name: stdenv: fcitxPackage stdenv.system) pkgs_multiarch.stdenv;
 
     environment.variables = {
       GTK_IM_MODULE = "fcitx";
       QT_IM_MODULE  = "fcitx";
       XMODIFIERS    = "@im=fcitx";
     };
-    services.xserver.displayManager.sessionCommands = "${fcitxPackage}/bin/fcitx";
+    services.xserver.displayManager.sessionCommands = "${fcitxPackage pkgs.stdenv.system}/bin/fcitx";
   };
 }
diff --git a/nixos/modules/i18n/input-method/ibus.nix b/nixos/modules/i18n/input-method/ibus.nix
index f8e021f551e8..24f8f62c8399 100644
--- a/nixos/modules/i18n/input-method/ibus.nix
+++ b/nixos/modules/i18n/input-method/ibus.nix
@@ -1,14 +1,14 @@
-{ config, pkgs, lib, ... }:
+{ config, pkgs, pkgs_multiarch, lib, ... }:
 
 with lib;
 
 let
   cfg = config.i18n.inputMethod.ibus;
-  ibusPackage = pkgs.ibus-with-plugins.override { plugins = cfg.engines; };
-  ibusEngine = types.package // {
-    name  = "ibus-engine";
-    check = x: (lib.types.package.check x) && (attrByPath ["meta" "isIbusEngine"] false x);
-  };
+  ibusPackage = system: pkgs_multiarch.ibus-with-plugins.${system}.override { plugins = map (es: es.${system}) cfg.engines; };
+  ibusEngines = types.listOf (types.attrsOf (types.package // {
+    name  = "ibusEngine";
+    check = x: attrByPath ["meta" "isIbusEngine"] false x;
+  }));
 
   impanel =
     if cfg.panel != null
@@ -22,7 +22,7 @@ let
       [Desktop Entry]
       Name=IBus
       Type=Application
-      Exec=${ibusPackage}/bin/ibus-daemon --daemonize --xim ${impanel}
+      Exec=${ibusPackage pkgs.stdenv.system}/bin/ibus-daemon --daemonize --xim ${impanel}
     '';
   };
 in
@@ -30,9 +30,9 @@ in
   options = {
     i18n.inputMethod.ibus = {
       engines = mkOption {
-        type    = with types; listOf ibusEngine;
+        type    = ibusEngines;
         default = [];
-        example = literalExample "with pkgs.ibus-engines; [ mozc hangul ]";
+        example = literalExample "with pkgs_multiarch.ibus-engines; [ mozc hangul ]";
         description =
           let
             enginesDrv = filterAttrs (const isDerivation) pkgs.ibus-engines;
@@ -51,7 +51,7 @@ in
   };
 
   config = mkIf (config.i18n.inputMethod.enabled == "ibus") {
-    i18n.inputMethod.package = ibusPackage;
+    i18n.inputMethod.package = mapAttrs (name: stdenv: ibusPackage stdenv.system) pkgs_multiarch.stdenv;
 
     # Without dconf enabled it is impossible to use IBus
     environment.systemPackages = with pkgs; [
diff --git a/nixos/modules/i18n/input-method/nabi.nix b/nixos/modules/i18n/input-method/nabi.nix
index 87620ae4e7b2..5ef636f48ae2 100644
--- a/nixos/modules/i18n/input-method/nabi.nix
+++ b/nixos/modules/i18n/input-method/nabi.nix
@@ -1,9 +1,9 @@
-{ config, pkgs, lib, ... }:
+{ config, pkgs, pkgs_multiarch, lib, ... }:
 
 with lib;
 {
   config = mkIf (config.i18n.inputMethod.enabled == "nabi") {
-    i18n.inputMethod.package = pkgs.nabi;
+    i18n.inputMethod.package = pkgs_multiarch.nabi;
 
     environment.variables = {
       GTK_IM_MODULE = "nabi";
diff --git a/nixos/modules/i18n/input-method/uim.nix b/nixos/modules/i18n/input-method/uim.nix
index 7ad68bf851fe..2a13e323ca35 100644
--- a/nixos/modules/i18n/input-method/uim.nix
+++ b/nixos/modules/i18n/input-method/uim.nix
@@ -1,4 +1,4 @@
-{ config, pkgs, lib, ... }:
+{ config, pkgs, pkgs_multiarch, lib, ... }:
 
 with lib;
 
@@ -22,7 +22,7 @@ in
   };
 
   config = mkIf (config.i18n.inputMethod.enabled == "uim") {
-    i18n.inputMethod.package = pkgs.uim;
+    i18n.inputMethod.package = pkgs_multiarch.uim;
 
     environment.variables = {
       GTK_IM_MODULE = "uim";
