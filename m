From: "Keenan Weaver" <keenanweaver@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] soundfont-fluid: 3 -> 3.1
Date: Thu, 24 Dec 2026 03:00:52 +0000
Message-ID: <606757.patch.3e8f8e745901@nixpkgs.nixlore.dev>
In-Reply-To: <606757@nixpkgs.nixlore.dev>
References: <606757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606757/commits/3e8f8e74590152ca743b281633fec45113561f78
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://tracker.debian.org/pkg/fluid-soundfont
---
 doc/release-notes/rl-2705.section.md        |  3 +++
 nixos/modules/services/audio/mpd.nix        |  2 +-
 pkgs/by-name/ea/easyabc/package.nix         |  2 +-
 pkgs/by-name/ec/ecwolf/package.nix          |  2 +-
 pkgs/by-name/ex/exult/package.nix           |  2 +-
 pkgs/by-name/le/lenmus/package.nix          |  2 +-
 pkgs/by-name/op/openttd/package.nix         |  2 +-
 pkgs/by-name/so/soundfont-fluid/package.nix | 29 +++++++++++++--------
 pkgs/by-name/ss/ss14-launcher/package.nix   |  2 +-
 pkgs/by-name/za/zandronum/package.nix       |  1 -
 pkgs/by-name/zm/zmusic/package.nix          |  3 +--
 11 files changed, 29 insertions(+), 21 deletions(-)

diff --git a/doc/release-notes/rl-2705.section.md b/doc/release-notes/rl-2705.section.md
index f0b1dbf3b9fa..f3ae6cfb888c 100644
--- a/doc/release-notes/rl-2705.section.md
+++ b/doc/release-notes/rl-2705.section.md
@@ -10,6 +10,9 @@
 
 <!-- To avoid merge conflicts, consider adding your item at an arbitrary place in the list instead. -->
 
+- `soundfont-fluid` now ships Frank Wen's original FluidR3 3.1 release and installs `FluidR3_GM.sf2` and `FluidR3_GS.sf2` instead of `FluidR3_GM2-2.sf2`.
+  The MuseScore-edited `FluidR3_GM2-2.sf2` is now available as `soundfont-fluid-musescore`.
+
 - `nvtopPackages` has been replaced by a single `nvtop` package that supports all GPU families.
   `nvtopPackages.full` and the per-family variants are now deprecated aliases of `nvtop`.
   Use `nvtop.override` to disable the GPU families you don't need, for example `nvtop.override { nvidia = false; }`.
diff --git a/nixos/modules/services/audio/mpd.nix b/nixos/modules/services/audio/mpd.nix
index 880a5cd2d9e0..a2ae315c274b 100644
--- a/nixos/modules/services/audio/mpd.nix
+++ b/nixos/modules/services/audio/mpd.nix
@@ -35,7 +35,7 @@ let
       decoder = (pureBlockSettings.decoder or [ ]) ++ [
         {
           plugin = "fluidsynth";
-          soundfont = "${pkgs.soundfont-fluid}/share/soundfonts/FluidR3_GM2-2.sf2";
+          soundfont = "${pkgs.soundfont-fluid}/share/soundfonts/FluidR3_GM.sf2";
         }
       ];
     };
diff --git a/pkgs/by-name/ea/easyabc/package.nix b/pkgs/by-name/ea/easyabc/package.nix
index 47be8da95473..764c4a35727b 100644
--- a/pkgs/by-name/ea/easyabc/package.nix
+++ b/pkgs/by-name/ea/easyabc/package.nix
@@ -26,7 +26,7 @@ python3.pkgs.buildPythonApplication {
   patches = [
     (replaceVars ./hardcoded-paths.patch {
       fluidsynth = "${fluidsynth}/lib/libfluidsynth.so";
-      soundfont = "${soundfont-fluid}/share/soundfonts/FluidR3_GM2-2.sf2";
+      soundfont = "${soundfont-fluid}/share/soundfonts/FluidR3_GM.sf2";
       ghostscript = "${ghostscript}/bin/gs";
     })
   ];
diff --git a/pkgs/by-name/ec/ecwolf/package.nix b/pkgs/by-name/ec/ecwolf/package.nix
index c2141d076973..1cedddddb198 100644
--- a/pkgs/by-name/ec/ecwolf/package.nix
+++ b/pkgs/by-name/ec/ecwolf/package.nix
@@ -36,7 +36,7 @@ stdenv.mkDerivation (finalAttrs: {
     substituteInPlace tools/updaterevision/UpdateRevision.cmake \
       --replace-fail "<unknown version>" "${finalAttrs.src.tag}"
     substituteInPlace src/id_sd.cpp \
-      --replace-fail "/usr/share/sounds/sf2/FluidR3_GM.sf2" "${soundfont-fluid}/share/soundfonts/FluidR3_GM2-2.sf2"
+      --replace-fail "/usr/share/sounds/sf2/FluidR3_GM.sf2" "${soundfont-fluid}/share/soundfonts/FluidR3_GM.sf2"
   '';
 
   nativeBuildInputs = [
diff --git a/pkgs/by-name/ex/exult/package.nix b/pkgs/by-name/ex/exult/package.nix
index e23cb41e427b..2592f12b6c15 100644
--- a/pkgs/by-name/ex/exult/package.nix
+++ b/pkgs/by-name/ex/exult/package.nix
@@ -123,7 +123,7 @@ stdenv.mkDerivation (finalAttrs: {
   '';
 
   postInstall = ''
-    ln -s ${soundfont-fluid}/share/soundfonts/FluidR3_GM2-2.sf2 $out/share/exult/default.sf2
+    ln -s ${soundfont-fluid}/share/soundfonts/FluidR3_GM.sf2 $out/share/exult/default.sf2
     cat > $out/share/exult/timidity.cfg <<EOF
     dir ${freepats}
     source ${freepats}/freepats.cfg
diff --git a/pkgs/by-name/le/lenmus/package.nix b/pkgs/by-name/le/lenmus/package.nix
index 745f08915694..fa309a3c3b96 100644
--- a/pkgs/by-name/le/lenmus/package.nix
+++ b/pkgs/by-name/le/lenmus/package.nix
@@ -67,7 +67,7 @@ stdenv.mkDerivation (finalAttrs: {
   preConfigure = ''
     mkdir res/fonts
     ln -s ${openlilylib-fonts.bravura}/share/lilypond/*/fonts/otf/Bravura.otf res/fonts/Bravura.otf
-    ln -s ${soundfont-fluid}/share/soundfonts/FluidR3_GM2-2.sf2 res/sounds/FluidR3_GM.sf2
+    ln -s ${soundfont-fluid}/share/soundfonts/FluidR3_GM.sf2 res/sounds/FluidR3_GM.sf2
   '';
 
   cmakeFlags = [
diff --git a/pkgs/by-name/op/openttd/package.nix b/pkgs/by-name/op/openttd/package.nix
index fb1743e66750..a4cae5954236 100644
--- a/pkgs/by-name/op/openttd/package.nix
+++ b/pkgs/by-name/op/openttd/package.nix
@@ -28,7 +28,7 @@
   versionCheckHook,
   xz,
   zlib,
-  soundfont-name ? "FluidR3_GM2-2",
+  soundfont-name ? "FluidR3_GM",
   withFluidSynth ? true,
   withOpenGFX ? true,
   withOpenMSX ? true,
diff --git a/pkgs/by-name/so/soundfont-fluid/package.nix b/pkgs/by-name/so/soundfont-fluid/package.nix
index 65fb2750e9b3..2d73aba1be68 100644
--- a/pkgs/by-name/so/soundfont-fluid/package.nix
+++ b/pkgs/by-name/so/soundfont-fluid/package.nix
@@ -1,29 +1,36 @@
 {
   lib,
-  stdenv,
   fetchurl,
+  stdenvNoCC,
 }:
 
-stdenv.mkDerivation {
-  pname = "Fluid";
-  version = "3";
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "soundfont-fluid";
+  version = "3.1";
+
+  __structuredAttrs = true;
+  strictDeps = true;
 
   src = fetchurl {
-    url = "https://ftp.osuosl.org/pub/musescore/soundfont/fluid-soundfont.tar.gz";
-    sha256 = "1f96bi0y6rms255yr8dfk436azvwk66c99j6p43iavyq8jg7c5f8";
+    url = "mirror://debian/pool/main/f/fluid-soundfont/fluid-soundfont_${finalAttrs.version}.orig.tar.gz";
+    hash = "sha256-JiGsqhx45KvbJL3RYyMMxXfmEnaTbWqm4xgFghQvA0M=";
   };
 
-  sourceRoot = ".";
-
   installPhase = ''
-    install -Dm644 "FluidR3 GM2-2.SF2" $out/share/soundfonts/FluidR3_GM2-2.sf2
+    runHook preInstall
+
+    install -Dm444 -t $out/share/soundfonts FluidR3_GM.sf2 FluidR3_GS.sf2
+    install -Dm444 -t $out/share/doc/soundfont-fluid README
+    install -Dm444 -t $out/share/licenses/soundfont-fluid COPYING
+
+    runHook postInstall
   '';
 
   meta = {
     description = "Frank Wen's pro-quality GM/GS soundfont";
     homepage = "https://www.ibiblio.org/thammer/HammerSound/hs_frontpage.html";
     license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ keenanweaver ];
     platforms = lib.platforms.all;
-    maintainers = [ ];
   };
-}
+})
diff --git a/pkgs/by-name/ss/ss14-launcher/package.nix b/pkgs/by-name/ss/ss14-launcher/package.nix
index 5766d8c31167..2487dfbf6abd 100644
--- a/pkgs/by-name/ss/ss14-launcher/package.nix
+++ b/pkgs/by-name/ss/ss14-launcher/package.nix
@@ -34,7 +34,7 @@
   soundfont-fluid,
 
   # Path to set ROBUST_SOUNDFONT_OVERRIDE to, essentially the default soundfont used.
-  soundfont-path ? "${soundfont-fluid}/share/soundfonts/FluidR3_GM2-2.sf2",
+  soundfont-path ? "${soundfont-fluid}/share/soundfonts/FluidR3_GM.sf2",
 }:
 let
   version = "0.41.1";
diff --git a/pkgs/by-name/za/zandronum/package.nix b/pkgs/by-name/za/zandronum/package.nix
index 4ee029e48576..161b2061a543 100644
--- a/pkgs/by-name/za/zandronum/package.nix
+++ b/pkgs/by-name/za/zandronum/package.nix
@@ -85,7 +85,6 @@ stdenv.mkDerivation (finalAttrs: {
   + lib.optionalString (!serverOnly) ''
     sed -i \
       -e "s@/usr/share/sounds/sf2/@${soundfont-fluid}/share/soundfonts/@g" \
-      -e "s@FluidR3_GM.sf2@FluidR3_GM2-2.sf2@g" \
       src/sound/music_fluidsynth_mididevice.cpp
   '';
 
diff --git a/pkgs/by-name/zm/zmusic/package.nix b/pkgs/by-name/zm/zmusic/package.nix
index 7c5a687de5c6..1d3c4620bab0 100644
--- a/pkgs/by-name/zm/zmusic/package.nix
+++ b/pkgs/by-name/zm/zmusic/package.nix
@@ -33,8 +33,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   postPatch = ''
     substituteInPlace source/mididevices/music_fluidsynth_mididevice.cpp \
-      --replace-fail "/usr/share/sounds/sf2" "${soundfont-fluid}/share/soundfonts" \
-      --replace-fail "FluidR3_GM.sf2" "FluidR3_GM2-2.sf2"
+      --replace-fail "/usr/share/sounds/sf2" "${soundfont-fluid}/share/soundfonts"
   '';
 
   nativeBuildInputs = [
