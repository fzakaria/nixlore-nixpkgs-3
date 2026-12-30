From: "Keenan Weaver" <keenanweaver@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] gemrb: modernize
Date: Wed, 30 Dec 2026 00:57:09 +0000
Message-ID: <609228.patch.5537540d426d@nixpkgs.nixlore.dev>
In-Reply-To: <609228@nixpkgs.nixlore.dev>
References: <609228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609228/commits/5537540d426d38c62c6cbc866615e16b230b0dc3
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ge/gemrb/package.nix | 81 +++++++++++++++----------------
 1 file changed, 38 insertions(+), 43 deletions(-)

diff --git a/pkgs/by-name/ge/gemrb/package.nix b/pkgs/by-name/ge/gemrb/package.nix
index 3dd1a2407722..2b8c0e9516eb 100644
--- a/pkgs/by-name/ge/gemrb/package.nix
+++ b/pkgs/by-name/ge/gemrb/package.nix
@@ -1,63 +1,59 @@
 {
   lib,
   stdenv,
-  runCommand,
   fetchFromGitHub,
-  cmake,
-  pkg-config,
-  imagemagick,
-  gtest,
   SDL2,
   SDL2_mixer,
+  cmake,
   freetype,
+  gtest,
   libGL,
-  libiconv,
   libpng,
   libvlc,
   libvorbis,
   libx11,
+  ninja,
+  nix-update-script,
   openal,
+  pkg-config,
   python3,
+  versionCheckHook,
   zlib,
   # the GLES backend on rpi is untested as I don't have the hardware
   backend ? if stdenv.hostPlatform.isx86 then "OpenGL" else "GLES",
 }:
 
-# Previously we only used libvlc *on* darwin, which is incorrect. According to
-# https://github.com/gemrb/gemrb/blob/master/INSTALL it is needed for some mac versions of some
-# games but there is obviously nothing wrong using those on linux.
-# Additionally, when gemrb adds support for the EE games, libvlc will be needed anyway.
-
-let
+stdenv.mkDerivation (finalAttrs: {
+  pname = "gemrb";
   version = "0.9.6";
 
+  __structuredAttrs = true;
+  strictDeps = true;
+
   src = fetchFromGitHub {
     owner = "gemrb";
     repo = "gemrb";
-    rev = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-gjSob1vvVO3yddtfY2F7W729DGP2jB06/Yf6ZyFNiZM=";
   };
 
-  icons = runCommand "gemrb-icons" { nativeBuildInputs = [ imagemagick ]; } ''
-    for s in 48 64 96 128 256 512 1024; do
-      size=''${s}x''${s}
-      dir=$out/share/icons/hicolor/$size
-      mkdir -p $dir
-      magick -background none -size $size ${src}/artwork/logo04-rb_only.svg -format png $dir/gemrb.png
-    done
+  # throws when en_US.UTF-8 is missing
+  postPatch = ''
+    substituteInPlace gemrb/core/Strings/UTF8Comparison.cpp \
+      --replace-fail 'en_US.UTF-8' 'C.UTF-8'
   '';
 
-in
-stdenv.mkDerivation (finalAttrs: {
-  pname = "gemrb";
-  inherit version src;
+  nativeBuildInputs = [
+    cmake
+    ninja
+    pkg-config
+  ];
 
   buildInputs = [
     SDL2
     SDL2_mixer
     freetype
     libGL
-    libiconv
     libpng
     libvlc
     libvorbis
@@ -67,30 +63,27 @@ stdenv.mkDerivation (finalAttrs: {
     zlib
   ];
 
-  nativeBuildInputs = [
-    cmake
-    pkg-config
-  ]
-  ++ lib.optionals (finalAttrs.finalPackage.doCheck or false) [ gtest ];
-
   cmakeFlags = [
-    (lib.cmakeFeature "DATA_DIR" "${placeholder "out"}/share/gemrb")
     (lib.cmakeFeature "EXAMPLE_CONF_DIR" "${placeholder "out"}/share/doc/gemrb/examples")
-    (lib.cmakeFeature "SYSCONF_DIR" "/etc")
-    # use the Mesa drivers for video on ARM (harmless on x86)
-    (lib.cmakeBool "DISABLE_VIDEOCORE" true)
-    (lib.cmakeFeature "LAYOUT" "opt")
     (lib.cmakeFeature "OPENGL_BACKEND" backend)
-    (lib.cmakeFeature "OpenGL_GL_PREFERENCE" "GLVND")
-    (lib.cmakeBool "USE_TESTS" (finalAttrs.finalPackage.doCheck or false))
+    (lib.cmakeFeature "SYSCONF_DIR" "/etc")
+    (lib.cmakeBool "USE_TESTS" finalAttrs.finalPackage.doCheck)
   ];
 
-  postInstall = ''
-    cp -r ${icons}/share/icons $out/share/
+  doCheck = true;
+  checkInputs = [ gtest ];
+
+  # tests write to the demo directory
+  preCheck = ''
+    export SDL_VIDEODRIVER=dummy
+    cp -r ../demo demo
+    substituteInPlace tester.cfg --replace-fail source/demo source/build/demo
   '';
 
-  # a bunch of tests fail in our sandbox
-  doCheck = false;
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
+  passthru.updateScript = nix-update-script { };
 
   meta = {
     description = "Reimplementation of the Infinity Engine, used by games such as Baldur's Gate";
@@ -101,8 +94,10 @@ stdenv.mkDerivation (finalAttrs: {
       ruleset (Baldur's Gate and Icewind Dale series, Planescape: Torment).
     '';
     homepage = "https://gemrb.org/";
-    license = lib.licenses.gpl2Only;
+    changelog = "https://github.com/gemrb/gemrb/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.gpl2Plus;
     maintainers = with lib.maintainers; [ peterhoeg ];
+    platforms = lib.platforms.linux;
     mainProgram = "gemrb";
   };
 })
