From: "Eric Sagnes" <eric.sagnes@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/8] desktop manager: use extensible option types
Date: Wed, 09 Nov 2016 02:54:45 +0000
Message-ID: <20271.patch.2eef3251d505@nixpkgs.nixlore.dev>
In-Reply-To: <20271@nixpkgs.nixlore.dev>
References: <20271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20271/commits/2eef3251d505c36cfe71f344e93b3ff95ccdb2de
X-GitHub-Login: ericsagnes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/module-list.nix                 |  9 ++++
 nixos/modules/rename.nix                      |  3 --
 .../services/x11/desktop-managers/default.nix | 51 +++++++++----------
 .../x11/desktop-managers/enlightenment.nix    |  9 ++--
 .../services/x11/desktop-managers/gnome3.nix  | 11 ++--
 .../services/x11/desktop-managers/kodi.nix    | 11 ++--
 .../services/x11/desktop-managers/lumina.nix  | 12 ++---
 .../services/x11/desktop-managers/lxqt.nix    |  9 ++--
 .../services/x11/desktop-managers/plasma5.nix | 12 ++---
 .../services/x11/desktop-managers/xfce.nix    | 12 ++---
 .../services/x11/desktop-managers/xterm.nix   |  9 ++--
 .../services/x11/display-managers/default.nix |  6 ++-
 12 files changed, 76 insertions(+), 78 deletions(-)

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 7afcb9051bd7..889ed167fdb9 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -598,6 +598,15 @@
   ./services/x11/unclutter.nix
   ./services/x11/unclutter-xfixes.nix
   ./services/x11/desktop-managers/default.nix
+  ./services/x11/desktop-managers/enlightenment.nix
+  ./services/x11/desktop-managers/gnome3.nix
+  ./services/x11/desktop-managers/kodi.nix
+  ./services/x11/desktop-managers/lumina.nix
+  ./services/x11/desktop-managers/lxqt.nix
+  ./services/x11/desktop-managers/none.nix
+  ./services/x11/desktop-managers/plasma5.nix
+  ./services/x11/desktop-managers/xfce.nix
+  ./services/x11/desktop-managers/xterm.nix
   ./services/x11/display-managers/auto.nix
   ./services/x11/display-managers/default.nix
   ./services/x11/display-managers/gdm.nix
diff --git a/nixos/modules/rename.nix b/nixos/modules/rename.nix
index c3fb5758edeb..72694ce1663e 100644
--- a/nixos/modules/rename.nix
+++ b/nixos/modules/rename.nix
@@ -108,9 +108,6 @@ with lib;
 
     (mkRenamedOptionModule [ "services" "hostapd" "extraCfg" ] [ "services" "hostapd" "extraConfig" ])
 
-    # Enlightenment
-    (mkRenamedOptionModule [ "services" "xserver" "desktopManager" "e19" "enable" ] [ "services" "xserver" "desktopManager" "enlightenment" "enable" ])
-
     # Iodine
     (mkRenamedOptionModule [ "services" "iodined" "enable" ] [ "services" "iodine" "server" "enable" ])
     (mkRenamedOptionModule [ "services" "iodined" "domain" ] [ "services" "iodine" "server" "domain" ])
diff --git a/nixos/modules/services/x11/desktop-managers/default.nix b/nixos/modules/services/x11/desktop-managers/default.nix
index c207aab5de0a..ca013f4ceb89 100644
--- a/nixos/modules/services/x11/desktop-managers/default.nix
+++ b/nixos/modules/services/x11/desktop-managers/default.nix
@@ -14,18 +14,19 @@ let
 in
 
 {
-  # Note: the order in which desktop manager modules are imported here
-  # determines the default: later modules (if enabled) are preferred.
-  # E.g., if Plasma 5 is enabled, it supersedes xterm.
-  imports = [
-    ./none.nix ./xterm.nix ./xfce.nix ./plasma5.nix ./lumina.nix
-    ./lxqt.nix ./enlightenment.nix ./gnome3.nix ./kodi.nix
-  ];
 
   options = {
 
     services.xserver.desktopManager = {
 
+      select = mkOption {
+        type = with types; listOf (enum [ ]);
+        default = [];
+        description = ''
+          Select which desktop manager to use.
+        '';
+      };
+
       wallpaper = {
         mode = mkOption {
           type = types.enum [ "center" "fill" "max" "scale" "tile" ];
@@ -84,26 +85,6 @@ in
         };
       };
 
-      default = mkOption {
-        type = types.str;
-        default = "";
-        example = "none";
-        description = "Default desktop manager loaded if none have been chosen.";
-        apply = defaultDM:
-          if defaultDM == "" && cfg.session.list != [] then
-            (head cfg.session.list).name
-          else if any (w: w.name == defaultDM) cfg.session.list then
-            defaultDM
-          else
-            throw ''
-              Default desktop manager (${defaultDM}) not found.
-              Probably you want to change
-                services.xserver.desktopManager.default = "${defaultDM}";
-              to one of
-                ${concatMapStringsSep "\n  " (w: "services.xserver.desktopManager.default = \"${w.name}\";") cfg.session.list}
-            '';
-      };
-
     };
 
   };
@@ -113,4 +94,20 @@ in
     environment.systemPackages =
       mkIf cfg.session.needBGPackages [ pkgs.feh ]; # xsetroot via xserver.enable
   };
+
+  imports = [
+   # backward compatibility for pre extensible option types
+   (mkMergedOptionModule
+     (map
+       (dm: [ "services" "xserver" "desktopManager" dm "enable" ])
+       [ "elightenment" "gnome3" "kodi" "lumina" "lxqt" "plasma5" "xfce" "xterm" ])
+     [ "services" "xserver" "desktopManager" "select" ]
+     (config:
+       filter (dm:
+         (getAttrFromPath [ "services" "xserver" "desktopManager" dm "enable" ] config) == true
+       ) [ "elightenment" "gnome3" "kodi" "lumina" "lxqt" "plasma5" "xfce" "xterm" ]))
+
+    (mkRemovedOptionModule [ "services" "xserver" "desktopManager" "default" ]
+      "The default desktop manager is the first item of the services.xserver.desktopManager.select list.")
+  ];
 }
diff --git a/nixos/modules/services/x11/desktop-managers/enlightenment.nix b/nixos/modules/services/x11/desktop-managers/enlightenment.nix
index b02eaf861a0d..3eea016d3275 100644
--- a/nixos/modules/services/x11/desktop-managers/enlightenment.nix
+++ b/nixos/modules/services/x11/desktop-managers/enlightenment.nix
@@ -6,7 +6,7 @@ let
 
   e = pkgs.enlightenment;
   xcfg = config.services.xserver;
-  cfg = xcfg.desktopManager.enlightenment;
+  dmcfg = config.services.xserver.desktopManager;
   GST_PLUGIN_PATH = lib.makeSearchPathOutput "lib" "lib/gstreamer-1.0" [
     pkgs.gst_all_1.gst-plugins-base
     pkgs.gst_all_1.gst-plugins-good
@@ -18,14 +18,13 @@ in
 {
   options = {
 
-    services.xserver.desktopManager.enlightenment.enable = mkOption {
-      default = false;
-      description = "Enable the Enlightenment desktop environment.";
+    services.xserver.desktopManager.select = mkOption {
+      type = with types; listOf (enum [ "enlightenment" ]);
     };
 
   };
 
-  config = mkIf (xcfg.enable && cfg.enable) {
+  config = mkIf (elem "enlightenment" dmcfg.select) {
 
     environment.systemPackages = [
       e.efl e.enlightenment
diff --git a/nixos/modules/services/x11/desktop-managers/gnome3.nix b/nixos/modules/services/x11/desktop-managers/gnome3.nix
index 5f99c2bcf1f1..1ca645fc64d1 100644
--- a/nixos/modules/services/x11/desktop-managers/gnome3.nix
+++ b/nixos/modules/services/x11/desktop-managers/gnome3.nix
@@ -3,6 +3,7 @@
 with lib;
 
 let
+  dmcfg = config.services.xserver.desktopManager;
   cfg = config.services.xserver.desktopManager.gnome3;
   gnome3 = config.environment.gnome3.packageSet;
 
@@ -50,11 +51,11 @@ in {
 
   options = {
 
+    services.xserver.desktopManager.select = mkOption {
+      type = with types; listOf (enum [ "gnome3" ]);
+    };
+
     services.xserver.desktopManager.gnome3 = {
-      enable = mkOption {
-        default = false;
-        description = "Enable Gnome 3 desktop manager.";
-      };
 
       sessionPath = mkOption {
         default = [];
@@ -95,7 +96,7 @@ in {
 
   };
 
-  config = mkIf cfg.enable {
+  config = mkIf (elem "gnome3" dmcfg.select) {
 
     # Enable helpful DBus services.
     security.polkit.enable = true;
diff --git a/nixos/modules/services/x11/desktop-managers/kodi.nix b/nixos/modules/services/x11/desktop-managers/kodi.nix
index 3ce49b9d2bf8..cee72ae97dcd 100644
--- a/nixos/modules/services/x11/desktop-managers/kodi.nix
+++ b/nixos/modules/services/x11/desktop-managers/kodi.nix
@@ -3,20 +3,17 @@
 with lib;
 
 let
-  cfg = config.services.xserver.desktopManager.kodi;
+  dmcfg = config.services.xserver.desktopManager;
 in
 
 {
   options = {
-    services.xserver.desktopManager.kodi = {
-      enable = mkOption {
-        default = false;
-        description = "Enable the kodi multimedia center.";
-      };
+    services.xserver.desktopManager.select = mkOption {
+      type = with types; listOf (enum [ "kodi" ]);
     };
   };
 
-  config = mkIf cfg.enable {
+  config = mkIf (elem "kodi" dmcfg.select) {
     services.xserver.desktopManager.session = [{
       name = "kodi";
       start = ''
diff --git a/nixos/modules/services/x11/desktop-managers/lumina.nix b/nixos/modules/services/x11/desktop-managers/lumina.nix
index ec5fbb13b323..c1e84690519a 100644
--- a/nixos/modules/services/x11/desktop-managers/lumina.nix
+++ b/nixos/modules/services/x11/desktop-managers/lumina.nix
@@ -4,24 +4,20 @@ with lib;
 
 let
 
-  xcfg = config.services.xserver;
-  cfg = xcfg.desktopManager.lumina;
+  dmcfg = config.services.xserver.desktopManager;
 
 in
 
 {
   options = {
 
-    services.xserver.desktopManager.lumina.enable = mkOption {
-      type = types.bool;
-      default = false;
-      description = "Enable the Lumina desktop manager";
+    services.xserver.desktopManager.select = mkOption {
+      type = with types; listOf (enum [ "lumina" ]);
     };
 
   };
 
-
-  config = mkIf (xcfg.enable && cfg.enable) {
+  config = mkIf (elem "lumina" dmcfg.select) {
 
     services.xserver.desktopManager.session = singleton {
       name = "lumina";
diff --git a/nixos/modules/services/x11/desktop-managers/lxqt.nix b/nixos/modules/services/x11/desktop-managers/lxqt.nix
index 89ad2882363d..0c4753e43450 100644
--- a/nixos/modules/services/x11/desktop-managers/lxqt.nix
+++ b/nixos/modules/services/x11/desktop-managers/lxqt.nix
@@ -13,6 +13,7 @@ let
       filter (x: !(builtins.elem (pkgName x) ysNames)) xs;
 
   xcfg = config.services.xserver;
+  dmcfg = xcfg.desktopManager;
   cfg = xcfg.desktopManager.lxqt;
 
 in
@@ -20,10 +21,8 @@ in
 {
   options = {
 
-    services.xserver.desktopManager.lxqt.enable = mkOption {
-      type = types.bool;
-      default = false;
-      description = "Enable the LXQt desktop manager";
+    services.xserver.desktopManager.select = mkOption {
+      type = with types; listOf (enum [ "lxqt" ]);
     };
 
     environment.lxqt.excludePackages = mkOption {
@@ -35,7 +34,7 @@ in
 
   };
 
-  config = mkIf (xcfg.enable && cfg.enable) {
+  config = mkIf (elem "lxqt" dmcfg.select) {
 
     services.xserver.desktopManager.session = singleton {
       name = "lxqt";
diff --git a/nixos/modules/services/x11/desktop-managers/plasma5.nix b/nixos/modules/services/x11/desktop-managers/plasma5.nix
index 2216104be31a..eb5cabc32bfd 100644
--- a/nixos/modules/services/x11/desktop-managers/plasma5.nix
+++ b/nixos/modules/services/x11/desktop-managers/plasma5.nix
@@ -4,6 +4,7 @@ with lib;
 
 let
 
+  dmcfg = config.services.xserver.desktopManager;
   xcfg = config.services.xserver;
   cfg = xcfg.desktopManager.plasma5;
 
@@ -14,12 +15,11 @@ in
 {
   options = {
 
+    services.xserver.desktopManager.select = mkOption {
+      type = with types; listOf (enum [ "plasma5" ]);
+    };
+
     services.xserver.desktopManager.plasma5 = {
-      enable = mkOption {
-        type = types.bool;
-        default = false;
-        description = "Enable the Plasma 5 (KDE 5) desktop environment.";
-      };
 
       enableQt4Support = mkOption {
         type = types.bool;
@@ -48,7 +48,7 @@ in
       environment.systemPackages = [ (kdeWrapper cfg.extraPackages) ];
     })
 
-    (mkIf (xcfg.enable && cfg.enable) {
+    (mkIf (elem "plasma5" dmcfg.select) {
       services.xserver.desktopManager.session = singleton {
         name = "plasma5";
         bgSupport = true;
diff --git a/nixos/modules/services/x11/desktop-managers/xfce.nix b/nixos/modules/services/x11/desktop-managers/xfce.nix
index 9c42dc8781b9..b374e5807a77 100644
--- a/nixos/modules/services/x11/desktop-managers/xfce.nix
+++ b/nixos/modules/services/x11/desktop-managers/xfce.nix
@@ -6,18 +6,18 @@ let
 
   xcfg = config.services.xserver;
   cfg = xcfg.desktopManager.xfce;
+  dmcfg = config.services.xserver.desktopManager;
 
 in
 
 {
   options = {
 
+    services.xserver.desktopManager.select = mkOption {
+      type = with types; listOf (enum [ "xfce" ]);
+    };
+
     services.xserver.desktopManager.xfce = {
-      enable = mkOption {
-        type = types.bool;
-        default = false;
-        description = "Enable the Xfce desktop environment.";
-      };
 
       thunarPlugins = mkOption {
         default = [];
@@ -58,7 +58,7 @@ in
   };
 
 
-  config = mkIf (xcfg.enable && cfg.enable) {
+  config = mkIf (elem "xfce" dmcfg.select) {
 
     services.xserver.desktopManager.session = singleton
       { name = "xfce";
diff --git a/nixos/modules/services/x11/desktop-managers/xterm.nix b/nixos/modules/services/x11/desktop-managers/xterm.nix
index 29752ff405e2..c64f35dfd2a1 100644
--- a/nixos/modules/services/x11/desktop-managers/xterm.nix
+++ b/nixos/modules/services/x11/desktop-managers/xterm.nix
@@ -4,21 +4,20 @@ with lib;
 
 let
 
-  cfg = config.services.xserver.desktopManager.xterm;
+  dmcfg = config.services.xserver.desktopManager;
 
 in
 
 {
   options = {
 
-    services.xserver.desktopManager.xterm.enable = mkOption {
-      default = true;
-      description = "Enable a xterm terminal as a desktop manager.";
+    services.xserver.desktopManager.select = mkOption {
+      type = with types; listOf (enum [ "xterm" ]);
     };
 
   };
 
-  config = mkIf (config.services.xserver.enable && cfg.enable) {
+  config = mkIf (elem "xterm" dmcfg.select) {
 
     services.xserver.desktopManager.session = singleton
       { name = "xterm";
diff --git a/nixos/modules/services/x11/display-managers/default.nix b/nixos/modules/services/x11/display-managers/default.nix
index a247f66554df..427bb981af6e 100644
--- a/nixos/modules/services/x11/display-managers/default.nix
+++ b/nixos/modules/services/x11/display-managers/default.nix
@@ -27,6 +27,10 @@ let
     Xft.hintstyle: hintslight
   '';
 
+  defaultDM =
+    if cfg.desktopManager.select == [] then "none"
+    else head cfg.desktopManager.select;
+
   # file provided by services.xserver.displayManager.session.script
   xsession = wm: dm: pkgs.writeScript "xsession"
     ''
@@ -140,7 +144,7 @@ let
       windowManager="''${sessionType##*+}"
       : ''${windowManager:=${cfg.windowManager.default}}
       desktopManager="''${sessionType%%+*}"
-      : ''${desktopManager:=${cfg.desktopManager.default}}
+      : ''${desktopManager:=${defaultDM}}
 
       # Start the window manager.
       case "$windowManager" in
