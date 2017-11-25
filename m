From: =?utf-8?q?Christian_K=C3=B6gler?= <ck3d@gmx.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/13] vdr: simplified plugin system
Date: Sat, 25 Nov 2017 22:28:28 +0000
Message-ID: <32050.patch.29f0e8e987e2@nixpkgs.nixlore.dev>
In-Reply-To: <32050@nixpkgs.nixlore.dev>
References: <32050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32050/commits/29f0e8e987e2c36786fb8d232c717894ce1590ba
X-GitHub-Login: ck3d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/hardware/vdr.nix |  3 ++-
 pkgs/applications/video/vdr/default.nix | 12 ++++++-----
 pkgs/top-level/all-packages.nix         | 28 +++----------------------
 3 files changed, 12 insertions(+), 31 deletions(-)

diff --git a/nixos/modules/services/hardware/vdr.nix b/nixos/modules/services/hardware/vdr.nix
index e52af961a80a..f22471b7d5d6 100644
--- a/nixos/modules/services/hardware/vdr.nix
+++ b/nixos/modules/services/hardware/vdr.nix
@@ -17,7 +17,8 @@ in {
 
       package = mkOption {
         type = types.package;
-        default = pkgs.vdr-with-plugins;
+        default = pkgs.vdr;
+        example = literalExample "pkgs.wrapVdr.override { plugins = with pkgs.vdrPlugins; [ hello ]; }";
         description = "Package to use.";
       };
 
diff --git a/pkgs/applications/video/vdr/default.nix b/pkgs/applications/video/vdr/default.nix
index bcb92507ac7c..a04a1b0b8362 100644
--- a/pkgs/applications/video/vdr/default.nix
+++ b/pkgs/applications/video/vdr/default.nix
@@ -63,9 +63,11 @@ let
     };
 
   };
-in {
-  inherit vdr;
-  skincurses = (mkPlugin "skincurses").overrideAttrs(
+in vdr // {
+  plugins = {
+    skincurses = (mkPlugin "skincurses").overrideAttrs(
     oldAttr: { buildInputs = oldAttr.buildInputs ++ [ ncurses ]; });
-} // stdenv.lib.genAttrs [ "epgtableid0" "hello" "osddemo"
-  "pictures" "servicedemo" "status" "svdrpdemo" ] mkPlugin
+  } // (stdenv.lib.genAttrs [
+    "epgtableid0" "hello" "osddemo" "pictures" "servicedemo" "status" "svdrpdemo"
+  ] mkPlugin);
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index befee6e4a3f7..700ea1226eb9 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -23004,31 +23004,9 @@ in
 
   ghc-standalone-archive = callPackage ../os-specific/darwin/ghc-standalone-archive { inherit (darwin) cctools; };
 
-  vdrBundle = callPackage ../applications/video/vdr { };
-  vdr = vdrBundle.vdr;
-  vdrPlugins = recurseIntoAttrs (callPackage ../applications/video/vdr/plugins.nix { });
-  wrapVdr = { vdr }: callPackage ../applications/video/vdr/wrapper.nix {
-    inherit vdr;
-    plugins = let inherit (lib) optional optionals; in with vdrPlugins; with vdrBundle;
-      ([]
-      ++ optional (config.vdr.enableEpgTableId0 or false) epgtableid0
-      ++ optional (config.vdr.enableEpgSearch or false) epgsearch
-      ++ optional (config.vdr.enableHello or false) hello
-      ++ optional (config.vdr.enableFemon or false) femon
-      ++ optional (config.vdr.enableFritzbox or false) fritzbox
-      ++ optional (config.vdr.enableMarkAd or false) markad
-      ++ optional (config.vdr.enableOsdDemo or false) osddemo
-      ++ optional (config.vdr.enablePictures or false) pictures
-      ++ optional (config.vdr.enableServiceDemo or false) servicedemo
-      ++ optional (config.vdr.enableSkinCurses or false) skincurses
-      ++ optional (config.vdr.enableVAApiDevice or false) vaapidevice
-      ++ optional (config.vdr.enableStatus or false) status
-      ++ optional (config.vdr.enableSvdrpDemo or false) svdrpdemo
-      ++ optional (config.vdr.enableText2Skin or false) text2skin
-      ++ optional (config.vdr.enableVnsiServer or false) vnsiserver
-      );
-  };
-  vdr-with-plugins = wrapVdr { inherit vdr; };
+  vdr = callPackage ../applications/video/vdr { };
+  vdrPlugins = vdr.plugins // (recurseIntoAttrs (callPackage ../applications/video/vdr/plugins.nix { }));
+  wrapVdr = callPackage ../applications/video/vdr/wrapper.nix {};
 
   chrome-gnome-shell = callPackage  ../desktops/gnome-3/extensions/chrome-gnome-shell {};
 
