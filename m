From: "ndowens" <ndowens04@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] worker: init at 3.8.5
Date: Sun, 12 Feb 2017 19:41:48 +0000
Message-ID: <22711.patch.6f2ac3ec4f8e@nixpkgs.nixlore.dev>
In-Reply-To: <22711@nixpkgs.nixlore.dev>
References: <22711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22711/commits/6f2ac3ec4f8eacfb472ca9097916125640e5b1c8
X-GitHub-Login: ndowens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

	modified:   pkgs/top-level/all-packages.nix

	modified:   pkgs/top-level/all-packages.nix
---
 pkgs/applications/misc/worker/default.nix | 19 ++++++++++++++
 pkgs/top-level/all-packages.nix           | 30 ++++++-----------------
 2 files changed, 27 insertions(+), 22 deletions(-)
 create mode 100644 pkgs/applications/misc/worker/default.nix

diff --git a/pkgs/applications/misc/worker/default.nix b/pkgs/applications/misc/worker/default.nix
new file mode 100644
index 000000000000..e5701c63b514
--- /dev/null
+++ b/pkgs/applications/misc/worker/default.nix
@@ -0,0 +1,19 @@
+{pkgs, stdenv, xorg, fetchurl }:
+
+stdenv.mkDerivation rec {
+  name = "worker";
+  version = "3.8.5";
+
+src = fetchurl {
+  url = "http://www.boomerangsworld.de/cms/worker/downloads/${name}-${version}.tar.gz";
+  sha256 = "1xy02jdf60wg2jycinl6682xg4zvphdj80f8xgs26ip45iqgkmvw";
+};
+
+buildInputs = with pkgs; [ xorg.libX11 ];
+
+meta = with stdenv.lib; {
+  description = "a two-pane file manager with advanced file manipulation features";
+  homepage = "http://www.boomerangsworld.de/cms/worker/index.html";
+  licenses = license.gpl2;
+};
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index a5ddc9d34284..fa4f03d1aeb6 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -816,8 +816,6 @@ with pkgs;
 
   discount = callPackage ../tools/text/discount { };
 
-  diskscan = callPackage ../tools/misc/diskscan { };
-
   disorderfs = callPackage ../tools/filesystems/disorderfs {
     asciidoc = asciidoc-full;
   };
@@ -1096,8 +1094,6 @@ with pkgs;
 
   cdecl = callPackage ../development/tools/cdecl { };
 
-  cdi2iso = callPackage ../tools/cd-dvd/cdi2iso { };
-
   cdrdao = callPackage ../tools/cd-dvd/cdrdao { };
 
   cdrkit = callPackage ../tools/cd-dvd/cdrkit { };
@@ -5949,9 +5945,7 @@ with pkgs;
 
   self = callPackage_i686 ../development/interpreters/self { };
 
-  spark = spark_21;
-  spark_16 = callPackage ../applications/networking/cluster/spark { version = "1.6.0"; };
-  spark_21 = callPackage ../applications/networking/cluster/spark { version = "2.1.0"; };
+ 
 
   spidermonkey_1_8_5 = callPackage ../development/interpreters/spidermonkey/1.8.5.nix { };
   spidermonkey_17 = callPackage ../development/interpreters/spidermonkey/17.nix { };
@@ -6147,6 +6141,7 @@ with pkgs;
     pythonPackages = python2Packages;
   };
   buildbot-worker = callPackage ../development/tools/build-managers/buildbot/worker.nix {
+
     pythonPackages = python2Packages;
   };
   buildbot-plugins = callPackage ../development/tools/build-managers/buildbot/plugins.nix {
@@ -7778,9 +7773,7 @@ with pkgs;
 
   jsoncpp = callPackage ../development/libraries/jsoncpp { };
 
-  jsonnet = callPackage ../development/compilers/jsonnet {
-    emscripten = emscripten.override {python=python2;};
-  };
+  jsonnet = callPackage ../development/compilers/jsonnet { };
 
   libjson = callPackage ../development/libraries/libjson { };
 
@@ -9355,8 +9348,6 @@ with pkgs;
 
   rabbitmq-c = callPackage ../development/libraries/rabbitmq-c {};
 
-  range-v3 = callPackage ../development/libraries/range-v3 {};
-
   rabbitmq-java-client = callPackage ../development/libraries/rabbitmq-java-client {};
 
   raul = callPackage ../development/libraries/audio/raul { };
@@ -12885,10 +12876,6 @@ with pkgs;
 
   doodle = callPackage ../applications/search/doodle { };
 
-  droopy = callPackage ../applications/networking/droopy {
-    inherit (python3Packages) wrapPython;
-  };
-
   drumgizmo = callPackage ../applications/audio/drumgizmo { };
 
   dunst = callPackage ../applications/misc/dunst { };
@@ -15588,12 +15575,14 @@ with pkgs;
   wmii_hg = callPackage ../applications/window-managers/wmii-hg { };
 
   wordnet = callPackage ../applications/misc/wordnet { };
-
+  
+  worker = callPackage  ../applications/misc/worker { };
+  
   workrave = callPackage ../applications/misc/workrave {
     inherit (gnome2) GConf gconfmm;
     inherit (python27Packages) cheetah;
   };
-
+  
   wpsoffice = callPackage ../applications/office/wpsoffice {};
 
   wrapFirefox = callPackage ../applications/networking/browsers/firefox/wrapper.nix { };
@@ -15616,15 +15605,12 @@ with pkgs;
       ++ optional (cfg.enableMAME or false) mame
       ++ optional (cfg.enableMednafenPCEFast or false) mednafen-pce-fast
       ++ optional (cfg.enableMednafenPSX or false) mednafen-psx
-      ++ optional (cfg.enableMednafenSaturn or false) mednafen-saturn
-      ++ optional (cfg.enableMGBA or false) mgba
       ++ optional (cfg.enableMupen64Plus or false) mupen64plus
       ++ optional (cfg.enableNestopia or false) nestopia
       ++ optional (cfg.enablePicodrive or false) picodrive
       ++ optional (cfg.enablePrboom or false) prboom
       ++ optional (cfg.enablePPSSPP or false) ppsspp
       ++ optional (cfg.enableQuickNES or false) quicknes
-      ++ optional (cfg.enableReicast or false) reicast
       ++ optional (cfg.enableScummVM or false) scummvm
       ++ optional (cfg.enableSnes9x or false) snes9x
       ++ optional (cfg.enableSnes9xNext or false) snes9x-next
@@ -17832,7 +17818,7 @@ with pkgs;
 
   tewi-font = callPackage ../data/fonts/tewi  {};
 
-  tex4ht = callPackage ../tools/typesetting/tex/tex4ht { tetex = null; };
+  tex4ht = callPackage ../tools/typesetting/tex/tex4ht { };
 
   texFunctions = callPackage ../tools/typesetting/tex/nix pkgs;
 
