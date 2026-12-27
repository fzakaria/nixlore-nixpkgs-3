From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 027/100] jasper: enable structuredAttrs, use tag, add pkgConfigModules and test
Date: Sun, 27 Dec 2026 04:26:01 +0000
Message-ID: <607904.patch.c7d28a497d45@nixpkgs.nixlore.dev>
In-Reply-To: <607904@nixpkgs.nixlore.dev>
References: <607904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607904/commits/c7d28a497d45af5fb284eeb7af7d995109e6138d
X-GitHub-Login: vpayno
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ja/jasper/package.nix | 12 ++++++++++--
 1 file changed, 10 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ja/jasper/package.nix b/pkgs/by-name/ja/jasper/package.nix
index eafddf6b27f5..fa6314a14145 100644
--- a/pkgs/by-name/ja/jasper/package.nix
+++ b/pkgs/by-name/ja/jasper/package.nix
@@ -8,6 +8,7 @@
   libjpeg,
   pkg-config,
   stdenv,
+  testers,
   enableHEIFCodec ? true,
   enableJPGCodec ? true,
   enableOpenGL ? true,
@@ -20,7 +21,7 @@ stdenv.mkDerivation (finalAttrs: {
   src = fetchFromGitHub {
     owner = "jasper-software";
     repo = "jasper";
-    rev = "version-${finalAttrs.version}";
+    tag = "version-${finalAttrs.version}";
     hash = "sha256-Z3eg3xNGFpvzvDp9ldYwh0JnrqfoaZQ7jc58hcZo+Qo=";
   };
 
@@ -70,9 +71,15 @@ stdenv.mkDerivation (finalAttrs: {
   # workaround taken from
   # https://github.com/openembedded/meta-openembedded/blob/907b9c0a/meta-oe/recipes-graphics/jasper/jasper_4.1.1.bb#L16
   preConfigure = lib.optionalString (!stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
-    cmakeFlagsArray+=(-DJAS_STDC_VERSION="$(echo __STDC_VERSION__ | $CXX -E -P -)")
+    cmakeFlags+=(-DJAS_STDC_VERSION="$(echo __STDC_VERSION__ | $CXX -E -P -)")
   '';
 
+  __structuredAttrs = true;
+
+  passthru.tests.pkg-config = testers.hasPkgConfigModules {
+    package = finalAttrs.finalPackage;
+  };
+
   meta = {
     homepage = "https://jasper-software.github.io/jasper/";
     description = "Image processing/coding toolkit";
@@ -97,6 +104,7 @@ stdenv.mkDerivation (finalAttrs: {
     mainProgram = "jasper";
     maintainers = [ ];
     platforms = lib.platforms.unix;
+    pkgConfigModules = [ "jasper" ];
   };
 })
 # TODO: investigate opengl support
