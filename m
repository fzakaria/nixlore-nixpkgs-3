From: "Anton-Latukha" <anton.latukha@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] handbrake: 1.2.0: add cmake, no cmake conf
Date: Mon, 17 Dec 2018 22:12:26 +0000
Message-ID: <52453.patch.42f660a3a069@nixpkgs.nixlore.dev>
In-Reply-To: <52453@nixpkgs.nixlore.dev>
References: <52453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52453/commits/42f660a3a069b77f06d0f379c499b9f470a6d768
X-GitHub-Login: Anton-Latukha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/video/handbrake/default.nix | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/video/handbrake/default.nix b/pkgs/applications/video/handbrake/default.nix
index 63034b09af73..9d43104364ea 100644
--- a/pkgs/applications/video/handbrake/default.nix
+++ b/pkgs/applications/video/handbrake/default.nix
@@ -4,7 +4,7 @@
 #
 
 { stdenv, lib, fetchurl,
-  python2, pkgconfig, autoconf, automake, yasm, libtool, m4,
+  python2, pkgconfig, autoconf, automake, cmake, yasm, libtool, m4,
   fribidi, fontconfig, freetype, jansson, zlib,
   libass, libiconv, libsamplerate, libxml2, bzip2,
   ffmpeg_4, libtheora, x264, x265, libvpx, mpeg2dec,
@@ -35,8 +35,8 @@ stdenv.mkDerivation rec {
   };
 
   nativeBuildInputs = [
-    python2 pkgconfig autoconf automake yasm libtool m4
-  ] ++ lib.optionals useGtk [ wrapGAppsHook intltool ];
+    python2 pkgconfig autoconf automake cmake yasm libtool m4
+  ] ++ lib.optionals useGtk [ intltool wrapGAppsHook ];
 
   buildInputs = [
     fribidi fontconfig freetype jansson zlib
@@ -51,6 +51,10 @@ stdenv.mkDerivation rec {
     libgudev hicolor-icon-theme
   ] ++ lib.optional useFdk fdk_aac;
 
+  # NOTE: 2018-12-25: v1.2.0 now requires cmake dep
+  # (default distribution bundles&builds 3rd party libs),
+  # don't trigger cmake build
+  dontUseCmakeConfigure = true;
   enableParallelBuilding = true;
 
   preConfigure = ''
