From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] refactor to avoid code duplication
Date: Sat, 27 May 2017 14:35:48 +0000
Message-ID: <26156.patch.58bbc398cb2d@nixpkgs.nixlore.dev>
In-Reply-To: <26156@nixpkgs.nixlore.dev>
References: <26156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26156/commits/58bbc398cb2d531953406cfa39a6cf1f240140ab
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../services/x11/desktop-managers/default.nix    | 16 ----------------
 .../services/x11/display-managers/default.nix    | 16 ++++++++++++++--
 .../services/x11/window-managers/default.nix     |  9 ---------
 3 files changed, 14 insertions(+), 27 deletions(-)

diff --git a/nixos/modules/services/x11/desktop-managers/default.nix b/nixos/modules/services/x11/desktop-managers/default.nix
index d56050c36269..4b405786a9c8 100644
--- a/nixos/modules/services/x11/desktop-managers/default.nix
+++ b/nixos/modules/services/x11/desktop-managers/default.nix
@@ -7,10 +7,6 @@ let
   xcfg = config.services.xserver;
   cfg = xcfg.desktopManager;
 
-  # If desktop manager `d' isn't capable of setting a background and
-  # the xserver is enabled, `feh' or `xsetroot' are used as a fallback.
-  needBGCond = d: ! (d ? bgSupport && d.bgSupport) && xcfg.enable;
-
 in
 
 {
@@ -42,17 +38,7 @@ in
         apply = list: {
           list = map (d: d // {
             manage = "desktop";
-            start = d.start
-            + optionalString (needBGCond d) ''
-              if [ -e $HOME/.background-image ]; then
-                ${pkgs.feh}/bin/feh --bg-scale $HOME/.background-image
-              else
-                # Use a solid black background as fallback
-                ${pkgs.xorg.xsetroot}/bin/xsetroot -solid black
-              fi
-            '';
           }) list;
-          needBGPackages = [] != filter needBGCond list;
         };
       };
 
@@ -82,7 +68,5 @@ in
 
   config = {
     services.xserver.displayManager.session = cfg.session.list;
-    environment.systemPackages =
-      mkIf cfg.session.needBGPackages [ pkgs.feh ]; # xsetroot via xserver.enable
   };
 }
diff --git a/nixos/modules/services/x11/display-managers/default.nix b/nixos/modules/services/x11/display-managers/default.nix
index cf6efb7dae79..b3ccf2ddf390 100644
--- a/nixos/modules/services/x11/display-managers/default.nix
+++ b/nixos/modules/services/x11/display-managers/default.nix
@@ -16,6 +16,18 @@ let
   cfg = config.services.xserver;
   xorg = pkgs.xorg;
 
+  withBgSupport = list: map (d: d // {
+    start = d.start
+      + optionalString (d ? bgSupport && d.bgSupport)
+        (with pkgs; ''
+          if [ -e $HOME/.background-image ]; then
+            ${feh}/bin/feh --bg-scale $HOME/.background-image
+          else
+            ${xorg.xsetroot}/bin/xsetroot -solid black
+          fi
+        '');
+  }) list;
+
   fontconfig = config.fonts.fontconfig;
   xresourcesXft = pkgs.writeText "Xresources-Xft" ''
     ${optionalString (fontconfig.dpi != 0) ''Xft.dpi: ${toString fontconfig.dpi}''}
@@ -263,8 +275,8 @@ in
           followed by the window manager name.
         '';
         apply = list: rec {
-          wm = filter (s: s.manage == "window") list;
-          dm = filter (s: s.manage == "desktop") list;
+          wm = withBgSupport (filter (s: s.manage == "window") list);
+          dm = withBgSupport (filter (s: s.manage == "desktop") list);
           names = flip concatMap dm
             (d: map (w: d.name + optionalString (w.name != "none") ("+" + w.name))
               (filter (w: d.name != "none" || w.name != "none") wm));
diff --git a/nixos/modules/services/x11/window-managers/default.nix b/nixos/modules/services/x11/window-managers/default.nix
index 151d39fc5605..eef59159ec0b 100644
--- a/nixos/modules/services/x11/window-managers/default.nix
+++ b/nixos/modules/services/x11/window-managers/default.nix
@@ -54,15 +54,6 @@ in
         '';
         apply = map (d: d // {
           manage = "window";
-          start = d.start
-            + optionalString (d ? bgSupport && d.bgSupport)
-              ''
-                if [ -e $HOME/.background-image ]; then
-                  ${pkgs.feh}/bin/feh --bg-scale $HOME/.background-image
-                else
-                  ${pkgs.xorg.xsetroot}/bin/xsetroot -solid black
-                fi
-              '';
         });
       };
 
