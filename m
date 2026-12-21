From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] libavif: Remove gdk-pixbuf loader
Date: Mon, 21 Dec 2026 04:27:55 +0000
Message-ID: <605335.patch.d385b661ac8c@nixpkgs.nixlore.dev>
In-Reply-To: <605335@nixpkgs.nixlore.dev>
References: <605335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605335/commits/d385b661ac8cfee31579adf3356bcdcc5e7676e5
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It is going to be provided by gdk-pixbuf itself via glycin.
---
 pkgs/by-name/li/libavif/package.nix | 26 ++------------------------
 1 file changed, 2 insertions(+), 24 deletions(-)

diff --git a/pkgs/by-name/li/libavif/package.nix b/pkgs/by-name/li/libavif/package.nix
index 10cd1a4ef618..229c655e5b07 100644
--- a/pkgs/by-name/li/libavif/package.nix
+++ b/pkgs/by-name/li/libavif/package.nix
@@ -12,15 +12,11 @@
   libxml2,
   dav1d,
   libyuv,
-  gdk-pixbuf,
   makeWrapper,
   gtest,
 }:
 
 let
-  gdkPixbufModuleDir = "${placeholder "out"}/${gdk-pixbuf.moduleDir}";
-  gdkPixbufModuleFile = "${placeholder "out"}/${gdk-pixbuf.binaryDir}/avif-loaders.cache";
-
   libargparse = fetchFromGitHub {
     owner = "kmurray";
     repo = "libargparse";
@@ -46,9 +42,6 @@ stdenv.mkDerivation (finalAttrs: {
   };
 
   postPatch = ''
-    substituteInPlace contrib/gdk-pixbuf/avif.thumbnailer.in \
-      --replace-fail '@CMAKE_INSTALL_FULL_BINDIR@/gdk-pixbuf-thumbnailer' "$out/libexec/gdk-pixbuf-thumbnailer-avif"
-
     ln -s ${libargparse} ext/libargparse
   '';
 
@@ -59,7 +52,8 @@ stdenv.mkDerivation (finalAttrs: {
     "-DAVIF_CODEC_AOM=SYSTEM" # best encoder (slow but small)
     "-DAVIF_CODEC_DAV1D=SYSTEM" # best decoder (fast)
     "-DAVIF_BUILD_APPS=ON"
-    "-DAVIF_BUILD_GDK_PIXBUF=ON"
+    # Thumbnailer provided by glycin-thumbnailers, avif support by gdk-pixbuf itself.
+    "-DAVIF_BUILD_GDK_PIXBUF=OFF"
     "-DAVIF_LIBSHARPYUV=SYSTEM"
     "-DAVIF_LIBXML2=SYSTEM"
     "-DAVIF_BUILD_TESTS=ON"
@@ -69,12 +63,10 @@ stdenv.mkDerivation (finalAttrs: {
   nativeBuildInputs = [
     cmake
     pkg-config
-    gdk-pixbuf
     makeWrapper
   ];
 
   buildInputs = [
-    gdk-pixbuf
     gtest
     zlib
     libpng
@@ -91,22 +83,8 @@ stdenv.mkDerivation (finalAttrs: {
 
   strictDeps = true;
 
-  env.PKG_CONFIG_GDK_PIXBUF_2_0_GDK_PIXBUF_MODULEDIR = gdkPixbufModuleDir;
-
   doCheck = true;
 
-  postInstall = ''
-    GDK_PIXBUF_MODULEDIR=${gdkPixbufModuleDir} \
-    GDK_PIXBUF_MODULE_FILE=${gdkPixbufModuleFile} \
-    gdk-pixbuf-query-loaders --update-cache
-  ''
-  # Cross-compiled gdk-pixbuf doesn't support thumbnailers
-  + lib.optionalString (stdenv.hostPlatform == stdenv.buildPlatform) ''
-    mkdir -p "$out/bin"
-    makeWrapper ${gdk-pixbuf}/bin/gdk-pixbuf-thumbnailer "$out/libexec/gdk-pixbuf-thumbnailer-avif" \
-      --set GDK_PIXBUF_MODULE_FILE ${gdkPixbufModuleFile}
-  '';
-
   postFixup = ''
     substituteInPlace $dev/lib/cmake/libavif/libavif-config.cmake \
       --replace-fail "_IMPORT_PREFIX \"$out\"" "_IMPORT_PREFIX \"$dev\""
