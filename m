From: =?utf-8?q?Jos=C3=A9_Romildo_Malaquias?= <malaquias@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] supertux: 0.4.0 -> 0.5.0
Date: Fri, 30 Sep 2016 00:30:24 +0000
Message-ID: <19092.patch.dcde39d57a94@nixpkgs.nixlore.dev>
In-Reply-To: <19092@nixpkgs.nixlore.dev>
References: <19092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19092/commits/dcde39d57a94f99a89faca33bfcb4af4cc4a4735
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/super-tux/default.nix | 19 +++++++++++--------
 1 file changed, 11 insertions(+), 8 deletions(-)

diff --git a/pkgs/games/super-tux/default.nix b/pkgs/games/super-tux/default.nix
index 1981d3474d11..043861b6166b 100644
--- a/pkgs/games/super-tux/default.nix
+++ b/pkgs/games/super-tux/default.nix
@@ -1,18 +1,21 @@
-{ stdenv, fetchurl, cmake, pkgconfig, SDL2, SDL2_image, SDL2_mixer
-, curl, gettext, libogg, libvorbis, mesa, openal, physfs, boost, glew
-, libiconv }:
+{ stdenv, fetchurl, cmake, pkgconfig, SDL2, SDL2_image , curl
+, libogg, libvorbis, mesa, openal, boost, glew
+}:
 
 stdenv.mkDerivation rec {
   name = "supertux-${version}";
-  version = "0.4.0";
+  version = "0.5.0";
 
   src = fetchurl {
-    url = https://github.com/SuperTux/supertux/releases/download/v0.4.0/supertux-0.4.0.tar.bz2;
-    sha256 = "10ppmy6w77lxj8bdzjahc9bidgl4qgzr9rimn15rnqay84ydx3fi";
+    url = "https://github.com/SuperTux/supertux/releases/download/v${version}/SuperTux-v${version}-Source.tar.gz";
+    sha256 = "0fx7c7m6mfanqy7kln7yf6abb5l3r68picf32js2yls11jj0vbng";
   };
 
-  buildInputs = [ pkgconfig cmake SDL2 SDL2_image SDL2_mixer curl gettext
-                  libogg libvorbis mesa openal physfs boost glew libiconv ];
+  nativeBuildInputs = [ pkgconfig cmake ];
+
+  buildInputs = [ SDL2 SDL2_image curl libogg libvorbis mesa openal boost glew ];
+
+  cmakeFlags = [ "-DENABLE_BOOST_STATIC_LIBS=OFF" ];
 
   postInstall = ''
     mkdir $out/bin
