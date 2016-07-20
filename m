From: "Scott Olson" <scott@solson.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sfml: 2.2 -> 2.3
Date: Wed, 20 Jul 2016 07:19:16 +0000
Message-ID: <17121.patch.92f83964fa89@nixpkgs.nixlore.dev>
In-Reply-To: <17121@nixpkgs.nixlore.dev>
References: <17121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17121/commits/92f83964fa89bf7961c3ce548c9dd8e43a2c9447
X-GitHub-Login: solson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/sfml/default.nix | 19 ++++++++++++-------
 1 file changed, 12 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/libraries/sfml/default.nix b/pkgs/development/libraries/sfml/default.nix
index 7d4ce1616200..480cc81c53c5 100644
--- a/pkgs/development/libraries/sfml/default.nix
+++ b/pkgs/development/libraries/sfml/default.nix
@@ -1,14 +1,19 @@
-{ stdenv, fetchurl, cmake, libX11, freetype, libjpeg, openal, libsndfile
-, glew, libXrandr, libXrender, udev
+{ stdenv, fetchurl, cmake, libX11, freetype, libjpeg, openal, flac, libvorbis
+, glew, libXrandr, libXrender, udev, xcbutilimage
 }:
+
+let
+  version = "2.3";
+in
+
 stdenv.mkDerivation rec {
-  name = "sfml-2.2";
+  name = "sfml-${version}";
   src = fetchurl {
-    url = "https://github.com/LaurentGomila/SFML/archive/2.2.tar.gz";
-    sha256 = "1xbpzkqwgbsjdda7n3c2z5m16bhppz1z9rbhmhb8r1im7s95hd2l";
+    url = "https://github.com/LaurentGomila/SFML/archive/${version}.tar.gz";
+    sha256 = "12588hfs0pfsv20x3zhq0gdmxv9m7g27i5lfz88303kpglp9yzn2";
   };
-  buildInputs = [ cmake libX11 freetype libjpeg openal libsndfile glew
-                  libXrandr libXrender udev
+  buildInputs = [ cmake libX11 freetype libjpeg openal flac libvorbis glew
+                  libXrandr libXrender udev xcbutilimage
                 ];
   meta = with stdenv.lib; {
     homepage = http://www.sfml-dev.org/;
