From: "Thomas Tuegel" <ttuegel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/8] mgba: use Qt 5.4
Date: Sat, 19 Sep 2015 15:13:54 +0000
Message-ID: <9943.patch.8df4cbe20f8c@nixpkgs.nixlore.dev>
In-Reply-To: <9943@nixpkgs.nixlore.dev>
References: <9943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9943/commits/8df4cbe20f8c6ea90b913e298e03f3fda18c7be6
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/emulators/mgba/default.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/misc/emulators/mgba/default.nix b/pkgs/misc/emulators/mgba/default.nix
index e72e0ff99236..82f106889481 100644
--- a/pkgs/misc/emulators/mgba/default.nix
+++ b/pkgs/misc/emulators/mgba/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, fetchurl, cmake, ffmpeg, imagemagick, libzip, pkgconfig, qt53, SDL2 }:
+{ stdenv, fetchurl, cmake, ffmpeg, imagemagick, libzip, pkgconfig, qt5, SDL2 }:
 
 stdenv.mkDerivation rec {
   name = "mgba-0.3.0";
@@ -7,7 +7,10 @@ stdenv.mkDerivation rec {
     sha256 = "02zz6bdcwr1fx7i7dacff0s8mwp0pvabycp282qvhhx44x44q7fm";
   };
 
-  buildInputs = [ cmake ffmpeg imagemagick libzip pkgconfig qt53 SDL2 ];
+  buildInputs = [
+    cmake ffmpeg imagemagick libzip pkgconfig qt5.base qt5.multimedia
+    SDL2
+  ];
 
   enableParallelBuilding = true;
 
