From: "Matthew Bauer" <mjbauer95@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] mapnik: use provided configure script
Date: Wed, 14 Nov 2018 20:10:35 +0000
Message-ID: <50363.patch.9cac8feafb1e@nixpkgs.nixlore.dev>
In-Reply-To: <50363@nixpkgs.nixlore.dev>
References: <50363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50363/commits/9cac8feafb1e5607cd56e4b9019e2fb31038726c
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This gives us support for the class autoconf “./configure && make &&
make install” build-style.
---
 pkgs/development/libraries/mapnik/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/mapnik/default.nix b/pkgs/development/libraries/mapnik/default.nix
index 5a6a44285ed6..0c88cff77732 100644
--- a/pkgs/development/libraries/mapnik/default.nix
+++ b/pkgs/development/libraries/mapnik/default.nix
@@ -19,7 +19,7 @@ stdenv.mkDerivation rec {
   # a distinct dev output makes python-mapnik fail
   outputs = [ "out" ];
 
-  nativeBuildInputs = [ python scons ];
+  nativeBuildInputs = [ python ];
 
   buildInputs =
     [ boost cairo freetype gdal harfbuzz icu libjpeg libpng libtiff
@@ -31,7 +31,7 @@ stdenv.mkDerivation rec {
 
   prefixKey = "PREFIX=";
 
-  sconsFlags = [
+  configureFlags = [
     "BOOST_INCLUDES=${boost.dev}/include"
     "BOOST_LIBS=${boost.out}/lib"
     "CAIRO_INCLUDES=${cairo.dev}/include"
