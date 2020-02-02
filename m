From: "dkudriavtsev" <dkudriavtsev@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] added wrapper and renamed Make and Play data file
Date: Sun, 02 Feb 2020 03:28:37 +0000
Message-ID: <79068.patch.b9f98778d950@nixpkgs.nixlore.dev>
In-Reply-To: <79068@nixpkgs.nixlore.dev>
References: <79068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79068/commits/b9f98778d9502b93fd7f5824a582217f535bd461
X-GitHub-Login: anna328p
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/vvvvvv/default.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/games/vvvvvv/default.nix b/pkgs/games/vvvvvv/default.nix
index 66c86088cf8b..0a10db3711c9 100644
--- a/pkgs/games/vvvvvv/default.nix
+++ b/pkgs/games/vvvvvv/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, fetchurl, fetchFromGitHub, requireFile
+{ stdenv, fetchurl, fetchFromGitHub, requireFile, makeWrapper
 , SDL2, SDL2_mixer, cmake, ninja
 , Foundation
 , fullGame ? false }:
@@ -18,6 +18,7 @@ let
   } else fetchurl {
     # the data file for the free Make and Play edition
     url = https://thelettervsixtim.es/makeandplay/data.zip;
+    name = "mapdata.zip";
     sha256 = "1q2pzscrglmwfgdl8yj300wymwskh51iq66l4xcd0qk0q3g3rbkg";
   };
 
@@ -42,12 +43,12 @@ in stdenv.mkDerivation rec {
     SDL2 SDL2_mixer
   ] + stdenv.lib.optionalPlatform stdenv.lib.platforms.darwin [ Foundation ];
 
-  sourceRoot = "source/desktop_version";
+    sourceRoot = "source/desktop_version";
 
   installPhase = ''
     install -d $out/bin
     install -t $out/bin VVVVVV
-    install -T ${dataZip} $out/bin/data.zip
+    wrapProgram $out/bin/VVVVVV --add-flags "-assets ${dataZip}"
   '';
 
   meta = with stdenv.lib; {
