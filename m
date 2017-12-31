From: "Peter Hoeg" <peter@hoeg.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/8] simgear: 2017.3.1 -> 2017.4.0 and
Date: Sun, 31 Dec 2017 09:46:47 +0000
Message-ID: <33239.patch.a7797b3324c4@nixpkgs.nixlore.dev>
In-Reply-To: <33239@nixpkgs.nixlore.dev>
References: <33239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33239/commits/a7797b3324c4f537b3bcacc990e276f5eb582996
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/libraries/simgear/default.nix | 28 +++++++++++--------
 1 file changed, 16 insertions(+), 12 deletions(-)

diff --git a/pkgs/development/libraries/simgear/default.nix b/pkgs/development/libraries/simgear/default.nix
index d724ebbf3738..72d395a89ed3 100644
--- a/pkgs/development/libraries/simgear/default.nix
+++ b/pkgs/development/libraries/simgear/default.nix
@@ -1,22 +1,27 @@
-{ stdenv, fetchurl, plib, freeglut, xproto, libX11, libXext, xextproto, libXi
+{ stdenv, fetchFromGitHub, cmake
+, plib, freeglut, xproto, libX11, libXext, xextproto, libXi
 , inputproto, libICE, libSM, libXt, libXmu, mesa, boost, zlib, libjpeg, freealut
-, openscenegraph, openal, expat, cmake, apr
-, curl
+, openscenegraph, openal, expat, curl, apr
 }:
 
 stdenv.mkDerivation rec {
   name = "simgear-${version}";
-  version = "2017.3.1";
-  shortVersion = "2017.3";
+  version = "2017.4.0";
 
-  src = fetchurl {
-    url = "mirror://sourceforge/flightgear/release-${shortVersion}/${name}.tar.bz2";
-    sha256 = "1x71wvycs2bjgmmacswgk6091p65p46fr40mr7f4kcipnx88bq0f";
+  src = fetchFromGitHub {
+    owner  = "FlightGear";
+    repo   = "simgear";
+    rev    = "version/${version}";
+    sha256 = "0p2ww4iadafz95wqjh8l8lvhzx6jbz85nw6kfaqi8j1sif0m9vwm";
   };
 
-  buildInputs = [ plib freeglut xproto libX11 libXext xextproto libXi inputproto
-                  libICE libSM libXt libXmu mesa boost zlib libjpeg freealut
-                  openscenegraph openal expat cmake apr curl ];
+  buildInputs = [
+    plib freeglut xproto libX11 libXext xextproto libXi inputproto
+    libICE libSM libXt libXmu mesa boost zlib libjpeg freealut
+    openscenegraph openal expat apr curl
+  ];
+
+  nativeBuildInputs = [ cmake ];
 
   enableParallelBuilding = true;
 
@@ -28,4 +33,3 @@ stdenv.mkDerivation rec {
     license = licenses.lgpl2;
   };
 }
-
