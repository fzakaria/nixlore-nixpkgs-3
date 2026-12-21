From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] libjxl: Remove gdk-pixbuf loader
Date: Mon, 21 Dec 2026 04:27:53 +0000
Message-ID: <605335.patch.16f5ca5af5eb@nixpkgs.nixlore.dev>
In-Reply-To: <605335@nixpkgs.nixlore.dev>
References: <605335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605335/commits/16f5ca5af5ebe34b69588b537bb7b8883adb2832
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It is going to be provided by gdk-pixbuf itself via glycin.
---
 pkgs/by-name/li/libjxl/package.nix | 30 +++---------------------------
 1 file changed, 3 insertions(+), 27 deletions(-)

diff --git a/pkgs/by-name/li/libjxl/package.nix b/pkgs/by-name/li/libjxl/package.nix
index d74bdc3d896f..413300389aa3 100644
--- a/pkgs/by-name/li/libjxl/package.nix
+++ b/pkgs/by-name/li/libjxl/package.nix
@@ -12,7 +12,6 @@
   libjpeg,
   libpng,
   libwebp,
-  gdk-pixbuf,
   openexr,
   pkg-config,
   makeWrapper,
@@ -22,13 +21,8 @@
   doxygen,
   python3,
   lcms2,
-  enablePlugins ? true,
 }:
 
-let
-  loadersPath = "${gdk-pixbuf.binaryDir}/jxl-loaders.cache";
-in
-
 stdenv.mkDerivation (finalAttrs: {
   pname = "libjxl";
   version = "0.13.0";
@@ -54,7 +48,6 @@ stdenv.mkDerivation (finalAttrs: {
   nativeBuildInputs = [
     cmake
     pkg-config
-    gdk-pixbuf
     makeWrapper
     asciidoc
     doxygen
@@ -88,7 +81,6 @@ stdenv.mkDerivation (finalAttrs: {
     libjpeg
     libpng
     libwebp
-    gdk-pixbuf
     openexr
     zlib
   ];
@@ -122,11 +114,9 @@ stdenv.mkDerivation (finalAttrs: {
     # TODO: Update this package to enable this (overridably via an option):
     # Viewer tools for evaluation.
     # "-DJPEGXL_ENABLE_VIEWERS=ON"
-  ]
-  ++ lib.optionals enablePlugins [
-    # Enable plugins, such as:
-    # * the `gdk-pixbuf` one, which allows applications like `eog` to load jpeg-xl files
-    "-DJPEGXL_ENABLE_PLUGINS=ON"
+
+    # Thumbnailer provided by glycin-thumbnailers, libjxl support by gdk-pixbuf itself
+    "-DJPEGXL_ENABLE_PLUGINS=OFF"
   ]
   ++ lib.optionals stdenv.hostPlatform.isStatic [
     "-DJPEGXL_STATIC=ON"
@@ -143,26 +133,12 @@ stdenv.mkDerivation (finalAttrs: {
     shopt -s extglob
     rm -rf third_party/!(sjpeg)/
     shopt -u extglob
-
-    substituteInPlace plugins/gdk-pixbuf/jxl.thumbnailer \
-      --replace-fail '/usr/bin/gdk-pixbuf-thumbnailer' "$out/libexec/gdk-pixbuf-thumbnailer-jxl"
   '';
 
   # Move `benchmark_xl` into a separate output to avoid a file collision
   # with the `benchmark_xl` binary provided by `jpegli`.
   postInstall = ''
     moveToOutput "bin/benchmark_xl" "$benchmark"
-  ''
-  + lib.optionalString enablePlugins ''
-    GDK_PIXBUF_MODULEDIR="$out/${gdk-pixbuf.moduleDir}" \
-    GDK_PIXBUF_MODULE_FILE="$out/${loadersPath}" \
-      gdk-pixbuf-query-loaders --update-cache
-  ''
-  # Cross-compiled gdk-pixbuf doesn't support thumbnailers
-  + lib.optionalString (enablePlugins && stdenv.hostPlatform == stdenv.buildPlatform) ''
-    mkdir -p "$out/bin"
-    makeWrapper ${gdk-pixbuf}/bin/gdk-pixbuf-thumbnailer "$out/libexec/gdk-pixbuf-thumbnailer-jxl" \
-      --set GDK_PIXBUF_MODULE_FILE "$out/${loadersPath}"
   '';
 
   env = lib.optionalAttrs stdenv.hostPlatform.isAarch32 {
