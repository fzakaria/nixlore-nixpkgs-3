From: "Angel J" <78835633+iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] skia-aseprite: simplify build and enable structuredAttrs and strictDeps
Date: Fri, 18 Dec 2026 19:09:38 +0000
Message-ID: <604357.patch.4999ea9e2e81@nixpkgs.nixlore.dev>
In-Reply-To: <604357@nixpkgs.nixlore.dev>
References: <604357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604357/commits/4999ea9e2e81b7d61cedeaaa3fc22151dd1566c9
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Codex (GPT-6.3-Astra)
---
 pkgs/by-name/sk/skia-aseprite/package.nix | 51 +++++++++++------------
 1 file changed, 24 insertions(+), 27 deletions(-)

diff --git a/pkgs/by-name/sk/skia-aseprite/package.nix b/pkgs/by-name/sk/skia-aseprite/package.nix
index 0bc5ccc3d725..cbbfa07c8949 100644
--- a/pkgs/by-name/sk/skia-aseprite/package.nix
+++ b/pkgs/by-name/sk/skia-aseprite/package.nix
@@ -25,6 +25,9 @@ let
   depSrcs = import ./deps.nix { inherit fetchgit; };
 in
 clangStdenv.mkDerivation (finalAttrs: {
+  __structuredAttrs = true;
+  strictDeps = true;
+
   pname = "skia-aseprite";
   version = "m124-08a5439a6b";
 
@@ -45,29 +48,25 @@ clangStdenv.mkDerivation (finalAttrs: {
     cctools.libtool
   ];
 
-  # Using substituteInPlace because no clean upstream backport for GCC 15 exists for this version of Skia, newer versions fix this with large refactorings.
+  # GCC 15 no longer includes <cstdint> transitively.
   postPatch = ''
-    #include <cstdint>"
     substituteInPlace src/sksl/transform/SkSLTransform.h \
-      --replace-fail "#include <vector>" "#include <vector>
-    #include <cstdint>"
+      --replace-fail "#include <memory>" "#include <cstdint>
+    #include <memory>"
   '';
 
-  preConfigure = with depSrcs; ''
+  preConfigure = ''
     mkdir -p third_party/externals
-    ln -s ${angle2} third_party/externals/angle2
-    ln -s ${dng_sdk} third_party/externals/dng_sdk
-    ln -s ${icu} third_party/externals/icu
-    ln -s ${icu4x} third_party/externals/icu4x
-    ln -s ${piex} third_party/externals/piex
-    ln -s ${wuffs} third_party/externals/wuffs
+    ${lib.concatMapAttrsStringSep "\n" (
+      name: src: "ln -s ${src} third_party/externals/${name}"
+    ) depSrcs}
   '';
 
-  configurePhase = ''
-    runHook preConfigure
-    gn gen lib --args="is_debug=false is_official_build=true skia_use_system_icu=false extra_cflags=[\"-I${harfbuzzFull.dev}/include/harfbuzz\"]"
-    runHook postConfigure
-  '';
+  gnFlags = [
+    "is_official_build=true"
+    "skia_use_system_icu=false"
+    ''extra_cflags=["-I${harfbuzzFull.dev}/include/harfbuzz"]''
+  ];
 
   buildInputs = [
     expat
@@ -84,17 +83,17 @@ clangStdenv.mkDerivation (finalAttrs: {
     libgbm
   ];
 
-  buildPhase = ''
-    runHook preBuild
-    ninja -C lib skia modules
-    runHook postBuild
-  '';
+  ninjaFlags = [
+    "skia"
+    "modules"
+  ];
 
   installPhase = ''
     runHook preInstall
-    mkdir -p $out
 
-    # Glob will match all subdirs.
+    install -Dm644 -t "$out/lib" *.a
+
+    cd ../..
     shopt -s globstar
 
     # All these paths are used in some way when building Aseprite.
@@ -108,7 +107,6 @@ clangStdenv.mkDerivation (finalAttrs: {
       include/utils/**/*.h \
       include/ports/**/*.h \
       include/sksl/**/*.h \
-      lib/*.a \
       modules/skshaper/**/*.h \
       modules/skcms/**/*.h \
       modules/skunicode/**/*.h \
@@ -126,11 +124,10 @@ clangStdenv.mkDerivation (finalAttrs: {
   passthru.updateScript = [ ./update.sh ] ++ builtins.attrNames depSrcs;
 
   meta = {
-    description = "Complete 2D graphic library for drawing Text, Geometries, and Images (Aseprite's fork)";
+    description = "Aseprite's fork of the Skia 2D graphics library";
     homepage = "https://skia.org/";
     downloadPage = "https://github.com/aseprite/skia";
     license = lib.licenses.bsd3;
-    inherit (aseprite.meta) maintainers;
-    platforms = lib.platforms.all;
+    inherit (aseprite.meta) maintainers platforms;
   };
 })
