From: "Patrick Hilhorst" <git@hilhorst.be>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fontconfig: 2.12.6 -> 2.13.1
Date: Thu, 10 Jan 2019 14:51:41 +0000
Message-ID: <53759.patch.7302957f2fd5@nixpkgs.nixlore.dev>
In-Reply-To: <53759@nixpkgs.nixlore.dev>
References: <53759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53759/commits/7302957f2fd5b3001c73e16f724c76714c39aa53
X-GitHub-Login: Synthetica9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/fontconfig/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/libraries/fontconfig/default.nix b/pkgs/development/libraries/fontconfig/default.nix
index f730e3e3408f..614186b7b0b6 100644
--- a/pkgs/development/libraries/fontconfig/default.nix
+++ b/pkgs/development/libraries/fontconfig/default.nix
@@ -1,5 +1,5 @@
 { stdenv, substituteAll, fetchurl
-, pkgconfig, freetype, expat, libxslt, gperf, dejavu_fonts
+, pkgconfig, freetype, expat, libxslt, gperf, dejavu_fonts, libuuid
 }:
 
 /** Font configuration scheme
@@ -18,11 +18,11 @@ let
 in
 stdenv.mkDerivation rec {
   name = "fontconfig-${version}";
-  version = "2.12.6";
+  version = "2.13.1";
 
   src = fetchurl {
     url = "http://fontconfig.org/release/${name}.tar.bz2";
-    sha256 = "05zh65zni11kgnhg726gjbrd55swspdvhqbcnj5a5xh8gn03036g";
+    sha256 = "0hb700a68kk0ip51wdlnjjc682kvlrmb6q920mzajykdk0mdsmgn";
   };
 
   patches = [
@@ -35,7 +35,7 @@ stdenv.mkDerivation rec {
   outputs = [ "bin" "dev" "lib" "out" ]; # $out contains all the config
 
   propagatedBuildInputs = [ freetype ];
-  nativeBuildInputs = [ pkgconfig gperf libxslt ];
+  nativeBuildInputs = [ pkgconfig gperf libxslt libuuid ];
   buildInputs = [ expat ];
 
   configureFlags = [
