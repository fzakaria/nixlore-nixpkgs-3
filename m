From: "Chris Hodapp" <hodapp87@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mapnik: add optional PostgreSQL dependency for PostGIS input
Date: Thu, 20 Apr 2017 18:34:18 +0000
Message-ID: <25063.patch.26247ec635c9@nixpkgs.nixlore.dev>
In-Reply-To: <25063@nixpkgs.nixlore.dev>
References: <25063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25063/commits/26247ec635c977154f013ed2afb131a91b579dd8
X-GitHub-Login: Hodapp87
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/mapnik/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/mapnik/default.nix b/pkgs/development/libraries/mapnik/default.nix
index 661e1270e7f6..865f89bd591a 100644
--- a/pkgs/development/libraries/mapnik/default.nix
+++ b/pkgs/development/libraries/mapnik/default.nix
@@ -1,6 +1,8 @@
 { stdenv, fetchzip
 , boost, cairo, freetype, gdal, harfbuzz, icu, libjpeg, libpng, libtiff
 , libwebp, libxml2, proj, python2, scons, sqlite, zlib
+, postgresql ? null
+# Postgresql is needed only for the PostGIS input plugin
 }:
 
 stdenv.mkDerivation rec {
@@ -20,7 +22,7 @@ stdenv.mkDerivation rec {
 
   buildInputs =
     [ boost cairo freetype gdal harfbuzz icu libjpeg libpng libtiff
-      libwebp libxml2 proj python2 sqlite zlib
+      libwebp libxml2 proj python2 sqlite zlib postgresql
     ];
 
   configurePhase = ''
