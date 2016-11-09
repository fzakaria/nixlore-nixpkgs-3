From: "Eric Sagnes" <eric.sagnes@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/8] window manager: use extensible option types
Date: Wed, 09 Nov 2016 02:54:47 +0000
Message-ID: <20271.patch.e11c63f51b9c@nixpkgs.nixlore.dev>
In-Reply-To: <20271@nixpkgs.nixlore.dev>
References: <20271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20271/commits/e11c63f51b9cf1aebf662b2c7aa20f99a2f24206
X-GitHub-Login: ericsagnes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/module-list.nix                 | 24 ++++++-
 .../services/x11/display-managers/default.nix |  6 +-
 .../services/x11/window-managers/2bwm.nix     |  8 ++-
 .../x11/window-managers/afterstep.nix         |  8 ++-
 .../services/x11/window-managers/awesome.nix  | 10 +--
 .../services/x11/window-managers/bspwm.nix    |  9 ++-
 .../services/x11/window-managers/clfswm.nix   |  8 ++-
 .../services/x11/window-managers/compiz.nix   |  9 ++-
 .../services/x11/window-managers/default.nix  | 71 +++++++++----------
 .../services/x11/window-managers/dwm.nix      |  8 ++-
 .../services/x11/window-managers/exwm.nix     |  8 ++-
 .../services/x11/window-managers/fluxbox.nix  |  8 ++-
 .../services/x11/window-managers/fvwm.nix     |  9 ++-
 .../x11/window-managers/herbstluftwm.nix      |  9 ++-
 .../services/x11/window-managers/i3.nix       |  9 ++-
 .../services/x11/window-managers/icewm.nix    |  8 ++-
 .../services/x11/window-managers/jwm.nix      |  8 ++-
 .../services/x11/window-managers/metacity.nix |  7 +-
 .../services/x11/window-managers/mwm.nix      |  8 ++-
 .../services/x11/window-managers/notion.nix   |  8 ++-
 .../services/x11/window-managers/openbox.nix  |  8 ++-
 .../services/x11/window-managers/oroborus.nix |  8 ++-
 .../services/x11/window-managers/pekwm.nix    |  8 ++-
 .../services/x11/window-managers/qtile.nix    |  8 ++-
 .../x11/window-managers/ratpoison.nix         |  8 ++-
 .../services/x11/window-managers/sawfish.nix  |  8 ++-
 .../services/x11/window-managers/spectrwm.nix |  8 ++-
 .../services/x11/window-managers/stumpwm.nix  |  8 ++-
 .../services/x11/window-managers/twm.nix      |  8 ++-
 .../x11/window-managers/windowlab.nix         | 10 +--
 .../x11/window-managers/windowmaker.nix       |  8 ++-
 .../services/x11/window-managers/wmii.nix     |  8 ++-
 .../services/x11/window-managers/xmonad.nix   |  9 ++-
 33 files changed, 219 insertions(+), 131 deletions(-)

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 889ed167fdb9..59824f4b2a34 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -620,16 +620,36 @@
   ./services/x11/hardware/wacom.nix
   ./services/x11/redshift.nix
   ./services/x11/urxvtd.nix
+  ./services/x11/window-managers/2bwm.nix
+  ./services/x11/window-managers/afterstep.nix
   ./services/x11/window-managers/awesome.nix
-  #./services/x11/window-managers/compiz.nix
+  ./services/x11/window-managers/bspwm.nix
+  ./services/x11/window-managers/clfswm.nix
+  ./services/x11/window-managers/compiz.nix
   ./services/x11/window-managers/default.nix
+  ./services/x11/window-managers/dwm.nix
+  ./services/x11/window-managers/exwm.nix
   ./services/x11/window-managers/fluxbox.nix
+  ./services/x11/window-managers/fvwm.nix
+  ./services/x11/window-managers/herbstluftwm.nix
+  ./services/x11/window-managers/i3.nix
   ./services/x11/window-managers/icewm.nix
-  ./services/x11/window-managers/bspwm.nix
+  ./services/x11/window-managers/jwm.nix
   ./services/x11/window-managers/metacity.nix
+  ./services/x11/window-managers/mwm.nix
   ./services/x11/window-managers/none.nix
+  ./services/x11/window-managers/notion.nix
+  ./services/x11/window-managers/openbox.nix
+  ./services/x11/window-managers/oroborus.nix
+  ./services/x11/window-managers/pekwm.nix
+  ./services/x11/window-managers/qtile.nix
+  ./services/x11/window-managers/ratpoison.nix
+  ./services/x11/window-managers/sawfish.nix
+  ./services/x11/window-managers/spectrwm.nix
+  ./services/x11/window-managers/stumpwm.nix
   ./services/x11/window-managers/twm.nix
   ./services/x11/window-managers/windowlab.nix
+  ./services/x11/window-managers/windowmaker.nix
   ./services/x11/window-managers/wmii.nix
   ./services/x11/window-managers/xmonad.nix
   ./services/x11/xautolock.nix
diff --git a/nixos/modules/services/x11/display-managers/default.nix b/nixos/modules/services/x11/display-managers/default.nix
index 427bb981af6e..813929e8f1e3 100644
--- a/nixos/modules/services/x11/display-managers/default.nix
+++ b/nixos/modules/services/x11/display-managers/default.nix
@@ -31,6 +31,10 @@ let
     if cfg.desktopManager.select == [] then "none"
     else head cfg.desktopManager.select;
 
+  defaultWM =
+    if cfg.windowManager.select == [] then "none"
+    else head cfg.windowManager.select;
+
   # file provided by services.xserver.displayManager.session.script
   xsession = wm: dm: pkgs.writeScript "xsession"
     ''
@@ -142,7 +146,7 @@ let
       # extract those (see:
       # http://wiki.bash-hackers.org/syntax/pe#substring_removal).
       windowManager="''${sessionType##*+}"
-      : ''${windowManager:=${cfg.windowManager.default}}
+      : ''${windowManager:=${defaultWM}}
       desktopManager="''${sessionType%%+*}"
       : ''${desktopManager:=${defaultDM}}
 
diff --git a/nixos/modules/services/x11/window-managers/2bwm.nix b/nixos/modules/services/x11/window-managers/2bwm.nix
index e3f5ec7dbe67..b35cd61916e5 100644
--- a/nixos/modules/services/x11/window-managers/2bwm.nix
+++ b/nixos/modules/services/x11/window-managers/2bwm.nix
@@ -4,7 +4,7 @@ with lib;
 
 let
 
-  cfg = config.services.xserver.windowManager."2bwm";
+  wmcfg = config.services.xserver.windowManager;
 
 in
 
@@ -13,13 +13,15 @@ in
   ###### interface
 
   options = {
-    services.xserver.windowManager."2bwm".enable = mkEnableOption "2bwm";
+    services.xserver.windowManager.select = mkOption {
+      type = with types; listOf (enum [ "2bwm" ]);
+    };
   };
 
 
   ###### implementation
 
-  config = mkIf cfg.enable {
+  config = mkIf (elem "2bwm" wmcfg.select) {
 
     services.xserver.windowManager.session = singleton
       { name = "2bwm";
diff --git a/nixos/modules/services/x11/window-managers/afterstep.nix b/nixos/modules/services/x11/window-managers/afterstep.nix
index ba88a64c702a..0abc4aa9750c 100644
--- a/nixos/modules/services/x11/window-managers/afterstep.nix
+++ b/nixos/modules/services/x11/window-managers/afterstep.nix
@@ -3,16 +3,18 @@
 with lib;
 
 let
-  cfg = config.services.xserver.windowManager.afterstep;
+  wmcfg = config.services.xserver.windowManager;
 in
 {
   ###### interface
   options = {
-    services.xserver.windowManager.afterstep.enable = mkEnableOption "afterstep";
+    services.xserver.windowManager.select = mkOption {
+      type = with types; listOf (enum [ "afterstep" ]);
+    };
   };
 
   ###### implementation
-  config = mkIf cfg.enable {
+  config = mkIf (elem "afterstep" wmcfg.select) {
     services.xserver.windowManager.session = singleton {
       name = "afterstep";
       start = ''
diff --git a/nixos/modules/services/x11/window-managers/awesome.nix b/nixos/modules/services/x11/window-managers/awesome.nix
index eb97449c6bd9..cfb9ce851c11 100644
--- a/nixos/modules/services/x11/window-managers/awesome.nix
+++ b/nixos/modules/services/x11/window-managers/awesome.nix
@@ -3,7 +3,7 @@
 with lib;
 
 let
-
+  wmcfg = config.services.xserver.windowManager;
   cfg = config.services.xserver.windowManager.awesome;
   awesome = cfg.package;
   inherit (pkgs.luaPackages) getLuaPath getLuaCPath;
@@ -15,9 +15,11 @@ in
 
   options = {
 
-    services.xserver.windowManager.awesome = {
+    services.xserver.windowManager.select = mkOption {
+      type = with types; listOf (enum [ "awesome" ]);
+    };
 
-      enable = mkEnableOption "Awesome window manager";
+    services.xserver.windowManager.awesome = {
 
       luaModules = mkOption {
         default = [];
@@ -40,7 +42,7 @@ in
 
   ###### implementation
 
-  config = mkIf cfg.enable {
+  config = mkIf (elem "awesome" wmcfg.select) {
 
     services.xserver.windowManager.session = singleton
       { name = "awesome";
diff --git a/nixos/modules/services/x11/window-managers/bspwm.nix b/nixos/modules/services/x11/window-managers/bspwm.nix
index 6783ac3479e6..8873e5212794 100644
--- a/nixos/modules/services/x11/window-managers/bspwm.nix
+++ b/nixos/modules/services/x11/window-managers/bspwm.nix
@@ -3,14 +3,17 @@
 with lib;
 
 let
+  wmcfg = config.services.xserver.windowManager;
   cfg = config.services.xserver.windowManager.bspwm;
 in
 
 {
   options = {
-    services.xserver.windowManager.bspwm = {
-      enable = mkEnableOption "bspwm";
+    services.xserver.windowManager.select = mkOption {
+      type = with types; listOf (enum [ "bspwm" ]);
+    };
 
+    services.xserver.windowManager.bspwm = {
       package = mkOption {
         type        = types.package;
         default     = pkgs.bspwm;
@@ -53,7 +56,7 @@ in
     };
   };
 
-  config = mkIf cfg.enable {
+  config = mkIf (elem "bspwm" wmcfg.select) {
     services.xserver.windowManager.session = singleton {
       name  = "bspwm";
       start = ''
diff --git a/nixos/modules/services/x11/window-managers/clfswm.nix b/nixos/modules/services/x11/window-managers/clfswm.nix
index 176c1f461271..bdd91086c4d2 100644
--- a/nixos/modules/services/x11/window-managers/clfswm.nix
+++ b/nixos/modules/services/x11/window-managers/clfswm.nix
@@ -3,15 +3,17 @@
 with lib;
 
 let
-  cfg = config.services.xserver.windowManager.clfswm;
+  wmcfg = config.services.xserver.windowManager;
 in
 
 {
   options = {
-    services.xserver.windowManager.clfswm.enable = mkEnableOption "clfswm";
+    services.xserver.windowManager.select = mkOption {
+      type = with types; listOf (enum [ "clfswm" ]);
+    };
   };
 
-  config = mkIf cfg.enable {
+  config = mkIf (elem "clfswm" wmcfg.select) {
     services.xserver.windowManager.session = singleton {
       name = "clfswm";
       start = ''
diff --git a/nixos/modules/services/x11/window-managers/compiz.nix b/nixos/modules/services/x11/window-managers/compiz.nix
index 539a83f99068..662064ea3688 100644
--- a/nixos/modules/services/x11/window-managers/compiz.nix
+++ b/nixos/modules/services/x11/window-managers/compiz.nix
@@ -4,6 +4,7 @@ with lib;
 
 let
 
+  wmcfg = config.services.xserver.windowManager;
   cfg = config.services.xserver.windowManager.compiz;
   xorg = config.services.xserver.package;
 
@@ -13,9 +14,11 @@ in
 
   options = {
 
-    services.xserver.windowManager.compiz = {
+    services.xserver.windowManager.select = mkOption {
+      type = with types; listOf (enum [ "compiz" ]);
+    };
 
-      enable = mkEnableOption "compiz";
+    services.xserver.windowManager.compiz = {
 
       renderingFlag = mkOption {
         default = "";
@@ -28,7 +31,7 @@ in
   };
 
 
-  config = mkIf cfg.enable {
+  config = mkIf (elem "compiz" wmcfg.select) {
 
     services.xserver.windowManager.session = singleton
       { name = "compiz";
diff --git a/nixos/modules/services/x11/window-managers/default.nix b/nixos/modules/services/x11/window-managers/default.nix
index 32ef34bdad2b..0255bf69bbda 100644
--- a/nixos/modules/services/x11/window-managers/default.nix
+++ b/nixos/modules/services/x11/window-managers/default.nix
@@ -7,38 +7,21 @@ let
 in
 
 {
-  imports = [
-    ./2bwm.nix
-    ./afterstep.nix
-    ./bspwm.nix
-    ./compiz.nix
-    ./dwm.nix
-    ./exwm.nix
-    ./fluxbox.nix
-    ./fvwm.nix
-    ./herbstluftwm.nix
-    ./i3.nix
-    ./jwm.nix
-    ./metacity.nix
-    ./mwm.nix
-    ./openbox.nix
-    ./pekwm.nix
-    ./notion.nix
-    ./ratpoison.nix
-    ./sawfish.nix
-    ./stumpwm.nix
-    ./spectrwm.nix
-    ./twm.nix
-    ./windowmaker.nix
-    ./wmii.nix
-    ./xmonad.nix
-    ./qtile.nix
-    ./none.nix ];
 
   options = {
 
     services.xserver.windowManager = {
 
+      select = mkOption {
+        type = with types; listOf (enum [ ]);
+        default = [];
+        description = ''
+          Select which window manager to use.
+          Selecting a window manager will automatically enable the X server.
+          The First item in the list will be made the default window manager.
+        '';
+      };
+
       session = mkOption {
         internal = true;
         default = [];
@@ -56,18 +39,6 @@ in
         });
       };
 
-      default = mkOption {
-        type = types.str;
-        default = "none";
-        example = "wmii";
-        description = "Default window manager loaded if none have been chosen.";
-        apply = defaultWM:
-          if any (w: w.name == defaultWM) cfg.session then
-            defaultWM
-          else
-            throw "Default window manager (${defaultWM}) not found.";
-      };
-
     };
 
   };
@@ -75,4 +46,26 @@ in
   config = {
     services.xserver.displayManager.session = cfg.session;
   };
+
+  imports = [
+   # backward compatibility with pre-extensible option types
+   (let
+      wms = [
+        "2bwm" "afterstep" "awesome" "bspwm" "clfswm" "compiz" "dwm" "exwm" "fluxbox"
+        "fvwm" "herbstluftwm" "i3" "icewm" "jwm" "metacity" "mwm" "notion" "openbox"
+        "oroborus" "pekwm" "qtile" "ratpoison" "sawfish" "spectrwm" "stumpwm" "twm"
+        "windowlab" "windowmaker" "wmii" "xmonad"
+      ];
+    in mkMergedOptionModule
+     (map
+       (wm: [ "services" "xserver" "windowManager" wm "enable" ])
+       wms)
+     [ "services" "xserver" "windowManager" "select" ]
+     (config:
+       filter (wm:
+         (getAttrFromPath [ "services" "xserver" "windowManager" wm "enable" ] config) == true
+       ) wms))
+    (mkRemovedOptionModule [ "services" "xserver" "windowManager" "default" ] 
+      "The default window manager is the first item of the services.xserver.windowManager.select list.")
+  ];
 }
diff --git a/nixos/modules/services/x11/window-managers/dwm.nix b/nixos/modules/services/x11/window-managers/dwm.nix
index a74bfce097de..33fe3ef062e7 100644
--- a/nixos/modules/services/x11/window-managers/dwm.nix
+++ b/nixos/modules/services/x11/window-managers/dwm.nix
@@ -4,7 +4,7 @@ with lib;
 
 let
 
-  cfg = config.services.xserver.windowManager.dwm;
+  wmcfg = config.services.xserver.windowManager;
 
 in
 
@@ -13,13 +13,15 @@ in
   ###### interface
 
   options = {
-    services.xserver.windowManager.dwm.enable = mkEnableOption "dwm";
+    services.xserver.windowManager.select = mkOption {
+      type = with types; listOf (enum [ "dwm" ]);
+    };
   };
 
 
   ###### implementation
 
-  config = mkIf cfg.enable {
+  config = mkIf (elem "bspwm" wmcfg.select) {
 
     services.xserver.windowManager.session = singleton
       { name = "dwm";
diff --git a/nixos/modules/services/x11/window-managers/exwm.nix b/nixos/modules/services/x11/window-managers/exwm.nix
index dc1d957c1709..ddcc912f89ce 100644
--- a/nixos/modules/services/x11/window-managers/exwm.nix
+++ b/nixos/modules/services/x11/window-managers/exwm.nix
@@ -3,6 +3,7 @@
 with lib;
 
 let
+  wmcfg = config.services.xserver.windowManager;
   cfg = config.services.xserver.windowManager.exwm;
   loadScript = pkgs.writeText "emacs-exwm-load" ''
     (require 'exwm)
@@ -17,8 +18,11 @@ in
 
 {
   options = {
+    services.xserver.windowManager.select = mkOption {
+      type = with types; listOf (enum [ "exwm" ]);
+    };
+
     services.xserver.windowManager.exwm = {
-      enable = mkEnableOption "exwm";
       enableDefaultConfig = mkOption {
         default = true;
         type = lib.types.bool;
@@ -42,7 +46,7 @@ in
     };
   };
 
-  config = mkIf cfg.enable {
+  config = mkIf (elem "exwm" wmcfg.select) {
     services.xserver.windowManager.session = singleton {
       name = "exwm";
       start = ''
diff --git a/nixos/modules/services/x11/window-managers/fluxbox.nix b/nixos/modules/services/x11/window-managers/fluxbox.nix
index b409335702af..185cbfd5d969 100644
--- a/nixos/modules/services/x11/window-managers/fluxbox.nix
+++ b/nixos/modules/services/x11/window-managers/fluxbox.nix
@@ -3,16 +3,18 @@
 with lib;
 
 let
-  cfg = config.services.xserver.windowManager.fluxbox;
+  wmcfg = config.services.xserver.windowManager;
 in
 {
   ###### interface
   options = {
-    services.xserver.windowManager.fluxbox.enable = mkEnableOption "fluxbox";
+    services.xserver.windowManager.select = mkOption {
+      type = with types; listOf (enum [ "fluxbox" ]);
+    };
   };
 
   ###### implementation
-  config = mkIf cfg.enable {
+  config = mkIf (elem "fluxbox" wmcfg.select) {
     services.xserver.windowManager.session = singleton {
       name = "fluxbox";
       start = ''
diff --git a/nixos/modules/services/x11/window-managers/fvwm.nix b/nixos/modules/services/x11/window-managers/fvwm.nix
index 9a51b9cd6602..c0c992a6f2b8 100644
--- a/nixos/modules/services/x11/window-managers/fvwm.nix
+++ b/nixos/modules/services/x11/window-managers/fvwm.nix
@@ -3,6 +3,7 @@
 with lib;
 
 let
+  wmcfg = config.services.xserver.windowManager;
   cfg = config.services.xserver.windowManager.fvwm;
   fvwm = pkgs.fvwm.override { gestures = cfg.gestures; };
 in
@@ -12,9 +13,11 @@ in
   ###### interface
 
   options = {
-    services.xserver.windowManager.fvwm = {
-      enable = mkEnableOption "Fvwm window manager";
+    services.xserver.windowManager.select = mkOption {
+      type = with types; listOf (enum [ "fvwm" ]);
+    };
 
+    services.xserver.windowManager.fvwm = {
       gestures = mkOption {
         default = false;
         type = types.bool;
@@ -26,7 +29,7 @@ in
 
   ###### implementation
 
-  config = mkIf cfg.enable {
+  config = mkIf (elem "fvwm" wmcfg.select) {
     services.xserver.windowManager.session = singleton
       { name = "fvwm";
         start =
diff --git a/nixos/modules/services/x11/window-managers/herbstluftwm.nix b/nixos/modules/services/x11/window-managers/herbstluftwm.nix
index e3ea61cb9a6b..53d7c76f8083 100644
--- a/nixos/modules/services/x11/window-managers/herbstluftwm.nix
+++ b/nixos/modules/services/x11/window-managers/herbstluftwm.nix
@@ -3,14 +3,17 @@
 with lib;
 
 let
+  wmcfg = config.services.xserver.windowManager;
   cfg = config.services.xserver.windowManager.herbstluftwm;
 in
 
 {
   options = {
-    services.xserver.windowManager.herbstluftwm = {
-      enable = mkEnableOption "herbstluftwm";
+    services.xserver.windowManager.select = mkOption {
+      type = with types; listOf (enum [ "herbstluftwm" ]);
+    };
 
+    services.xserver.windowManager.herbstluftwm = {
       configFile = mkOption {
         default     = null;
         type        = with types; nullOr path;
@@ -23,7 +26,7 @@ in
     };
   };
 
-  config = mkIf cfg.enable {
+  config = mkIf (elem "herbstluftwm" wmcfg.select) {
     services.xserver.windowManager.session = singleton {
       name = "herbstluftwm";
       start =
diff --git a/nixos/modules/services/x11/window-managers/i3.nix b/nixos/modules/services/x11/window-managers/i3.nix
index c9b0669e7ba5..577a479e46c2 100644
--- a/nixos/modules/services/x11/window-managers/i3.nix
+++ b/nixos/modules/services/x11/window-managers/i3.nix
@@ -3,13 +3,16 @@
 with lib;
 
 let
+  wmcfg = config.services.xserver.windowManager;
   cfg = config.services.xserver.windowManager.i3;
 in
 
 {
-  options.services.xserver.windowManager.i3 = {
-    enable = mkEnableOption "i3 window manager";
+  options.services.xserver.windowManager.select = mkOption {
+    type = with types; listOf (enum [ "i3" ]);
+  };
 
+  options.services.xserver.windowManager.i3 = {
     configFile = mkOption {
       default     = null;
       type        = with types; nullOr path;
@@ -53,7 +56,7 @@ in
     };
   };
 
-  config = mkIf cfg.enable {
+  config = mkIf (elem "i3" wmcfg.select) {
     services.xserver.windowManager.session = [{
       name  = "i3";
       start = ''
diff --git a/nixos/modules/services/x11/window-managers/icewm.nix b/nixos/modules/services/x11/window-managers/icewm.nix
index f4ae9222df67..d670bd504f4b 100644
--- a/nixos/modules/services/x11/window-managers/icewm.nix
+++ b/nixos/modules/services/x11/window-managers/icewm.nix
@@ -3,16 +3,18 @@
 with lib;
 
 let
-  cfg = config.services.xserver.windowManager.icewm;
+  wmcfg = config.services.xserver.windowManager;
 in
 {
   ###### interface
   options = {
-    services.xserver.windowManager.icewm.enable = mkEnableOption "icewm";
+    services.xserver.windowManager.select = mkOption {
+      type = with types; listOf (enum [ "icewm" ]);
+    };
   };
 
   ###### implementation
-  config = mkIf cfg.enable {
+  config = mkIf (elem "icewm" wmcfg.select) {
     services.xserver.windowManager.session = singleton
       { name = "icewm";
         start =
diff --git a/nixos/modules/services/x11/window-managers/jwm.nix b/nixos/modules/services/x11/window-managers/jwm.nix
index 0e8dab2e9224..944fe260d8f2 100644
--- a/nixos/modules/services/x11/window-managers/jwm.nix
+++ b/nixos/modules/services/x11/window-managers/jwm.nix
@@ -3,16 +3,18 @@
 with lib;
 
 let
-  cfg = config.services.xserver.windowManager.jwm;
+  wmcfg = config.services.xserver.windowManager;
 in
 {
   ###### interface
   options = {
-    services.xserver.windowManager.jwm.enable = mkEnableOption "jwm";
+    services.xserver.windowManager.select = mkOption {
+      type = with types; listOf (enum [ "jwm" ]);
+    };
   };
 
   ###### implementation
-  config = mkIf cfg.enable {
+  config = mkIf (elem "jwm" wmcfg.select) {
     services.xserver.windowManager.session = singleton {
       name = "jwm";
       start = ''
diff --git a/nixos/modules/services/x11/window-managers/metacity.nix b/nixos/modules/services/x11/window-managers/metacity.nix
index 436eccbaf0c2..89aa063c3e12 100644
--- a/nixos/modules/services/x11/window-managers/metacity.nix
+++ b/nixos/modules/services/x11/window-managers/metacity.nix
@@ -4,6 +4,7 @@ with lib;
 
 let
 
+  wmcfg = config.services.xserver.windowManager;
   cfg = config.services.xserver.windowManager.metacity;
   xorg = config.services.xserver.package;
   gnome = pkgs.gnome;
@@ -12,10 +13,12 @@ in
 
 {
   options = {
-    services.xserver.windowManager.metacity.enable = mkEnableOption "metacity";
+    services.xserver.windowManager.select = mkOption {
+      type = with types; listOf (enum [ "metacity" ]);
+    };
   };
 
-  config = mkIf cfg.enable {
+  config = mkIf (elem "metacity" wmcfg.select) {
 
     services.xserver.windowManager.session = singleton
       { name = "metacity";
diff --git a/nixos/modules/services/x11/window-managers/mwm.nix b/nixos/modules/services/x11/window-managers/mwm.nix
index 31f7b725f747..d102ccd08551 100644
--- a/nixos/modules/services/x11/window-managers/mwm.nix
+++ b/nixos/modules/services/x11/window-managers/mwm.nix
@@ -3,16 +3,18 @@
 with lib;
 
 let
-  cfg = config.services.xserver.windowManager.mwm;
+  wmcfg = config.services.xserver.windowManager;
 in
 {
   ###### interface
   options = {
-    services.xserver.windowManager.mwm.enable = mkEnableOption "mwm";
+    services.xserver.windowManager.select = mkOption {
+      type = with types; listOf (enum [ "mwm" ]);
+    };
   };
 
   ###### implementation
-  config = mkIf cfg.enable {
+  config = mkIf (elem "mwm" wmcfg.select) {
     services.xserver.windowManager.session = singleton {
       name = "mwm";
       start = ''
diff --git a/nixos/modules/services/x11/window-managers/notion.nix b/nixos/modules/services/x11/window-managers/notion.nix
index 4ece0d241c90..0bf7dd3d1495 100644
--- a/nixos/modules/services/x11/window-managers/notion.nix
+++ b/nixos/modules/services/x11/window-managers/notion.nix
@@ -3,15 +3,17 @@
 with lib;
 
 let
-  cfg = config.services.xserver.windowManager.notion;
+  wmcfg = config.services.xserver.windowManager;
 in
 
 {
   options = {
-    services.xserver.windowManager.notion.enable = mkEnableOption "notion";
+    services.xserver.windowManager.select = mkOption {
+      type = with types; listOf (enum [ "notion" ]);
+    };
   };
 
-  config = mkIf cfg.enable {
+  config = mkIf (elem "notion" wmcfg.select) {
     services.xserver.windowManager = {
       session = [{
         name = "notion";
diff --git a/nixos/modules/services/x11/window-managers/openbox.nix b/nixos/modules/services/x11/window-managers/openbox.nix
index 07ef77151e95..4359d239fd4d 100644
--- a/nixos/modules/services/x11/window-managers/openbox.nix
+++ b/nixos/modules/services/x11/window-managers/openbox.nix
@@ -3,15 +3,17 @@
 with lib;
 let
   inherit (lib) mkOption mkIf;
-  cfg = config.services.xserver.windowManager.openbox;
+  wmcfg = config.services.xserver.windowManager;
 in
 
 {
   options = {
-    services.xserver.windowManager.openbox.enable = mkEnableOption "openbox";
+    services.xserver.windowManager.select = mkOption {
+      type = with types; listOf (enum [ "openbox" ]);
+    };
   };
 
-  config = mkIf cfg.enable {
+  config = mkIf (elem "openbox" wmcfg.select) {
     services.xserver.windowManager = {
       session = [{
         name = "openbox";
diff --git a/nixos/modules/services/x11/window-managers/oroborus.nix b/nixos/modules/services/x11/window-managers/oroborus.nix
index bd7e3396864b..fe9c2c1b8a0a 100644
--- a/nixos/modules/services/x11/window-managers/oroborus.nix
+++ b/nixos/modules/services/x11/window-managers/oroborus.nix
@@ -3,16 +3,18 @@
 with lib;
 
 let
-  cfg = config.services.xserver.windowManager.oroborus;
+  wmcfg = config.services.xserver.windowManager;
 in
 {
   ###### interface
   options = {
-    services.xserver.windowManager.oroborus.enable = mkEnableOption "oroborus";
+    services.xserver.windowManager.select = mkOption {
+      type = with types; listOf (enum [ "oroborus" ]);
+    };
   };
 
   ###### implementation
-  config = mkIf cfg.enable {
+  config = mkIf (elem "oroborus" wmcfg.select) {
     services.xserver.windowManager.session = singleton {
       name = "oroborus";
       start = ''
diff --git a/nixos/modules/services/x11/window-managers/pekwm.nix b/nixos/modules/services/x11/window-managers/pekwm.nix
index 850335ce7ddf..4591b96342dc 100644
--- a/nixos/modules/services/x11/window-managers/pekwm.nix
+++ b/nixos/modules/services/x11/window-managers/pekwm.nix
@@ -3,16 +3,18 @@
 with lib;
 
 let
-  cfg = config.services.xserver.windowManager.pekwm;
+  wmcfg = config.services.xserver.windowManager;
 in
 {
   ###### interface
   options = {
-    services.xserver.windowManager.pekwm.enable = mkEnableOption "pekwm";
+    services.xserver.windowManager.select = mkOption {
+      type = with types; listOf (enum [ "pekwm" ]);
+    };
   };
 
   ###### implementation
-  config = mkIf cfg.enable {
+  config = mkIf (elem "pekwm" wmcfg.select) {
     services.xserver.windowManager.session = singleton {
       name = "pekwm";
       start = ''
diff --git a/nixos/modules/services/x11/window-managers/qtile.nix b/nixos/modules/services/x11/window-managers/qtile.nix
index 37f84f0903c3..9968b1ac9d50 100644
--- a/nixos/modules/services/x11/window-managers/qtile.nix
+++ b/nixos/modules/services/x11/window-managers/qtile.nix
@@ -3,15 +3,17 @@
 with lib;
 
 let
-  cfg = config.services.xserver.windowManager.qtile;
+  wmcfg = config.services.xserver.windowManager;
 in
 
 {
   options = {
-    services.xserver.windowManager.qtile.enable = mkEnableOption "qtile";
+    services.xserver.windowManager.select = mkOption {
+      type = with types; listOf (enum [ "qtile" ]);
+    };
   };
 
-  config = mkIf cfg.enable {
+  config = mkIf (elem "qtile" wmcfg.select) {
     services.xserver.windowManager.session = [{
       name = "qtile";
       start = ''
diff --git a/nixos/modules/services/x11/window-managers/ratpoison.nix b/nixos/modules/services/x11/window-managers/ratpoison.nix
index 0d58481d4579..48ac42d82c1f 100644
--- a/nixos/modules/services/x11/window-managers/ratpoison.nix
+++ b/nixos/modules/services/x11/window-managers/ratpoison.nix
@@ -3,16 +3,18 @@
 with lib;
 
 let
-  cfg = config.services.xserver.windowManager.ratpoison;
+  wmcfg = config.services.xserver.windowManager;
 in
 {
   ###### interface
   options = {
-    services.xserver.windowManager.ratpoison.enable = mkEnableOption "ratpoison";
+    services.xserver.windowManager.select = mkOption {
+      type = with types; listOf (enum [ "ratpoison" ]);
+    };
   };
 
   ###### implementation
-  config = mkIf cfg.enable {
+  config = mkIf (elem "ratpoison" wmcfg.select) {
     services.xserver.windowManager.session = singleton {
       name = "ratpoison";
       start = ''
diff --git a/nixos/modules/services/x11/window-managers/sawfish.nix b/nixos/modules/services/x11/window-managers/sawfish.nix
index b988b5e1829e..6acd77f40395 100644
--- a/nixos/modules/services/x11/window-managers/sawfish.nix
+++ b/nixos/modules/services/x11/window-managers/sawfish.nix
@@ -3,16 +3,18 @@
 with lib;
 
 let
-  cfg = config.services.xserver.windowManager.sawfish;
+  wmcfg = config.services.xserver.windowManager;
 in
 {
   ###### interface
   options = {
-    services.xserver.windowManager.sawfish.enable = mkEnableOption "sawfish";
+    services.xserver.windowManager.select = mkOption {
+      type = with types; listOf (enum [ "sawfish" ]);
+    };
   };
 
   ###### implementation
-  config = mkIf cfg.enable {
+  config = mkIf (elem "sawfish" wmcfg.select) {
     services.xserver.windowManager.session = singleton {
       name = "sawfish";
       start = ''
diff --git a/nixos/modules/services/x11/window-managers/spectrwm.nix b/nixos/modules/services/x11/window-managers/spectrwm.nix
index a1dc298d2426..79c47b56dd13 100644
--- a/nixos/modules/services/x11/window-managers/spectrwm.nix
+++ b/nixos/modules/services/x11/window-managers/spectrwm.nix
@@ -4,15 +4,17 @@
 with lib;
 
 let
-  cfg = config.services.xserver.windowManager.spectrwm;
+  wmcfg = config.services.xserver.windowManager;
 in
 
 {
   options = {
-    services.xserver.windowManager.spectrwm.enable = mkEnableOption "spectrwm";
+    services.xserver.windowManager.select = mkOption {
+      type = with types; listOf (enum [ "spectrwm" ]);
+    };
   };
 
-  config = mkIf cfg.enable {
+  config = mkIf (elem "spectrwm" wmcfg.select) {
     services.xserver.windowManager = {
       session = [{
         name = "spectrwm";
diff --git a/nixos/modules/services/x11/window-managers/stumpwm.nix b/nixos/modules/services/x11/window-managers/stumpwm.nix
index 3d3f2e0028c0..d6bf11f8fa1b 100644
--- a/nixos/modules/services/x11/window-managers/stumpwm.nix
+++ b/nixos/modules/services/x11/window-managers/stumpwm.nix
@@ -3,15 +3,17 @@
 with lib;
 
 let
-  cfg = config.services.xserver.windowManager.stumpwm;
+  wmcfg = config.services.xserver.windowManager;
 in
 
 {
   options = {
-    services.xserver.windowManager.stumpwm.enable = mkEnableOption "stumpwm";
+    services.xserver.windowManager.select = mkOption {
+      type = with types; listOf (enum [ "stumpwm" ]);
+    };
   };
 
-  config = mkIf cfg.enable {
+  config = mkIf (elem "stumpwm" wmcfg.select) {
     services.xserver.windowManager.session = singleton {
       name = "stumpwm";
       start = ''
diff --git a/nixos/modules/services/x11/window-managers/twm.nix b/nixos/modules/services/x11/window-managers/twm.nix
index fc09901aae3b..8e1c868929dd 100644
--- a/nixos/modules/services/x11/window-managers/twm.nix
+++ b/nixos/modules/services/x11/window-managers/twm.nix
@@ -4,7 +4,7 @@ with lib;
 
 let
 
-  cfg = config.services.xserver.windowManager.twm;
+  wmcfg = config.services.xserver.windowManager;
 
 in
 
@@ -13,13 +13,15 @@ in
   ###### interface
 
   options = {
-    services.xserver.windowManager.twm.enable = mkEnableOption "twm";
+    services.xserver.windowManager.select = mkOption {
+      type = with types; listOf (enum [ "twm" ]);
+    };
   };
 
 
   ###### implementation
 
-  config = mkIf cfg.enable {
+  config = mkIf (elem "twm" wmcfg.select) {
 
     services.xserver.windowManager.session = singleton
       { name = "twm";
diff --git a/nixos/modules/services/x11/window-managers/windowlab.nix b/nixos/modules/services/x11/window-managers/windowlab.nix
index fb891a39fa41..c00b8bd881ca 100644
--- a/nixos/modules/services/x11/window-managers/windowlab.nix
+++ b/nixos/modules/services/x11/window-managers/windowlab.nix
@@ -1,16 +1,18 @@
 {lib, pkgs, config, ...}:
 
+with lib;
 let
-  cfg = config.services.xserver.windowManager.windowlab;
+  wmcfg = config.services.xserver.windowManager;
 in
 
 {
   options = {
-    services.xserver.windowManager.windowlab.enable =
-      lib.mkEnableOption "windowlab";
+    services.xserver.windowManager.select = mkOption {
+      type = with types; listOf (enum [ "windowlab" ]);
+    };
   };
 
-  config = lib.mkIf cfg.enable {
+  config = mkIf (elem "windowlab" wmcfg.select) {
     services.xserver.windowManager = {
       session =
         [{ name  = "windowlab";
diff --git a/nixos/modules/services/x11/window-managers/windowmaker.nix b/nixos/modules/services/x11/window-managers/windowmaker.nix
index b62723758056..11a0085558b9 100644
--- a/nixos/modules/services/x11/window-managers/windowmaker.nix
+++ b/nixos/modules/services/x11/window-managers/windowmaker.nix
@@ -3,16 +3,18 @@
 with lib;
 
 let
-  cfg = config.services.xserver.windowManager.windowmaker;
+  wmcfg = config.services.xserver.windowManager;
 in
 {
   ###### interface
   options = {
-    services.xserver.windowManager.windowmaker.enable = mkEnableOption "windowmaker";
+    services.xserver.windowManager.select = mkOption {
+      type = with types; listOf (enum [ "windowmaker" ]);
+    };
   };
 
   ###### implementation
-  config = mkIf cfg.enable {
+  config = mkIf (elem "windowmaker" wmcfg.select) {
     services.xserver.windowManager.session = singleton {
       name = "windowmaker";
       start = ''
diff --git a/nixos/modules/services/x11/window-managers/wmii.nix b/nixos/modules/services/x11/window-managers/wmii.nix
index 30c8df782245..4dd21c059c50 100644
--- a/nixos/modules/services/x11/window-managers/wmii.nix
+++ b/nixos/modules/services/x11/window-managers/wmii.nix
@@ -3,15 +3,17 @@
 with lib;
 let
   inherit (lib) mkOption mkIf singleton;
-  cfg = config.services.xserver.windowManager.wmii;
+  wmcfg = config.services.xserver.windowManager;
   wmii = pkgs.wmii_hg;
 in
 {
   options = {
-    services.xserver.windowManager.wmii.enable = mkEnableOption "wmii";
+    services.xserver.windowManager.select = mkOption {
+      type = with types; listOf (enum [ "wmii" ]);
+    };
   };
 
-  config = mkIf cfg.enable {
+  config = mkIf (elem "wmii" wmcfg.select) {
     services.xserver.windowManager.session = singleton
       # stop wmii by
       #   $wmiir xwrite /ctl quit
diff --git a/nixos/modules/services/x11/window-managers/xmonad.nix b/nixos/modules/services/x11/window-managers/xmonad.nix
index e25a8ae22823..5e8c9388d0fd 100644
--- a/nixos/modules/services/x11/window-managers/xmonad.nix
+++ b/nixos/modules/services/x11/window-managers/xmonad.nix
@@ -3,6 +3,7 @@
 with lib;
 let
   inherit (lib) mkOption mkIf optionals literalExample;
+  wmcfg = config.services.xserver.windowManager;
   cfg = config.services.xserver.windowManager.xmonad;
   xmonad = pkgs.xmonad-with-packages.override {
     ghcWithPackages = cfg.haskellPackages.ghcWithPackages;
@@ -13,8 +14,11 @@ let
 in
 {
   options = {
+    services.xserver.windowManager.select = mkOption {
+      type = with types; listOf (enum [ "xmonad" ]);
+    };
+
     services.xserver.windowManager.xmonad = {
-      enable = mkEnableOption "xmonad";
       haskellPackages = mkOption {
         default = pkgs.haskellPackages;
         defaultText = "pkgs.haskellPackages";
@@ -49,7 +53,8 @@ in
       };
     };
   };
-  config = mkIf cfg.enable {
+
+  config = mkIf (elem "xmonad" wmcfg.select) {
     services.xserver.windowManager = {
       session = [{
         name = "xmonad";
