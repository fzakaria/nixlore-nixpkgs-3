From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] imagemagick: use ghostscript_headless
Date: Wed, 16 Dec 2026 14:05:26 +0000
Message-ID: <603207.patch.ff81e3c083c2@nixpkgs.nixlore.dev>
In-Reply-To: <603207@nixpkgs.nixlore.dev>
References: <603207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603207/commits/ff81e3c083c2fe2e3b1adf59726aad37651ab981
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/im/imagemagick/package.nix   | 10 +++++-----
 pkgs/by-name/pa/paperless-ngx/package.nix |  2 +-
 2 files changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/im/imagemagick/package.nix b/pkgs/by-name/im/imagemagick/package.nix
index 226f616c486d..229db223547b 100644
--- a/pkgs/by-name/im/imagemagick/package.nix
+++ b/pkgs/by-name/im/imagemagick/package.nix
@@ -17,7 +17,7 @@
   freetypeSupport ? true,
   freetype,
   ghostscriptSupport ? false,
-  ghostscript,
+  ghostscript_headless,
   libjpegSupport ? true,
   libjpeg,
   djvulibreSupport ? true,
@@ -107,7 +107,7 @@ stdenv.mkDerivation (finalAttrs: {
     "WebPEncodeDelegate=${lib.getExe' libwebp "cwebp"}"
   ]
   ++ lib.optionals ghostscriptSupport [
-    "PSDelegate=${lib.getExe' ghostscript "gs"}"
+    "PSDelegate=${lib.getExe' ghostscript_headless "gs"}"
   ]
   ++ [
     "--with-frozenpaths"
@@ -117,7 +117,7 @@ stdenv.mkDerivation (finalAttrs: {
     (lib.withFeature liblqr1Support "lqr")
     (lib.withFeature libjxlSupport "jxl")
     (lib.withFeature libultrahdrSupport "uhdr")
-    (lib.withFeatureAs ghostscriptSupport "gs-font-dir" "${ghostscript.fonts}/share/fonts")
+    (lib.withFeatureAs ghostscriptSupport "gs-font-dir" "${ghostscript_headless.fonts}/share/fonts")
     (lib.withFeature ghostscriptSupport "gslib")
     (lib.withFeature fftwSupport "fftw")
   ]
@@ -137,7 +137,7 @@ stdenv.mkDerivation (finalAttrs: {
   ]
   ++ lib.optional zlibSupport zlib
   ++ lib.optional fontconfigSupport fontconfig
-  ++ lib.optional ghostscriptSupport ghostscript
+  ++ lib.optional ghostscriptSupport ghostscript_headless
   ++ lib.optional liblqr1Support liblqr1
   ++ lib.optional libpngSupport libpng
   ++ lib.optional libraqmSupport libraqm
@@ -185,7 +185,7 @@ stdenv.mkDerivation (finalAttrs: {
   ''
   + lib.optionalString ghostscriptSupport ''
     for la in $out/lib/*.la; do
-      sed 's|-lgs|-L${lib.getLib ghostscript}/lib -lgs|' -i $la
+      sed 's|-lgs|-L${lib.getLib ghostscript_headless}/lib -lgs|' -i $la
     done
   '';
 
diff --git a/pkgs/by-name/pa/paperless-ngx/package.nix b/pkgs/by-name/pa/paperless-ngx/package.nix
index 2f112dba0283..5fdbfed90f59 100644
--- a/pkgs/by-name/pa/paperless-ngx/package.nix
+++ b/pkgs/by-name/pa/paperless-ngx/package.nix
@@ -36,7 +36,7 @@ let
 
   path = lib.makeBinPath [
     ghostscript_headless
-    (imagemagickBig.override { ghostscript = ghostscript_headless; })
+    imagemagickBig
     jbig2enc
     optipng
     pngquant
