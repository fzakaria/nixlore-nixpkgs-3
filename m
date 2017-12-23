From: "Joe Doyle" <joethedoyle@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] csfml: use fetchFromGitHub, add darwin platform
Date: Sat, 23 Dec 2017 03:33:59 +0000
Message-ID: <33000.patch.0a0921786350@nixpkgs.nixlore.dev>
In-Reply-To: <33000@nixpkgs.nixlore.dev>
References: <33000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33000/commits/0a0921786350ef0a915f06fd1f9d31f46585e4fc
X-GitHub-Login: jpdoyle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/csfml/default.nix | 14 +++++++++-----
 1 file changed, 9 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/libraries/csfml/default.nix b/pkgs/development/libraries/csfml/default.nix
index 5c212035bf8a..8f66b65e49ac 100644
--- a/pkgs/development/libraries/csfml/default.nix
+++ b/pkgs/development/libraries/csfml/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, fetchurl, cmake, sfml }:
+{ stdenv, fetchFromGitHub, cmake, sfml }:
 
 let
   version = "2.4";
@@ -6,12 +6,15 @@ in
 
 stdenv.mkDerivation {
   name = "csfml-${version}";
-  src = fetchurl {
-    url = "https://github.com/SFML/CSFML/archive/b5facb85d13bff451a5fd2d088a97472a685576c.tar.gz";
-    sha256 = "22c1fc871b278d96eec3d7d4fa1d49fb06d401689cabe678d51dc5b6be3b9205";
+  src = fetchFromGitHub {
+    owner = "SFML";
+    repo  = "CSFML";
+    rev   = "b5facb85d13bff451a5fd2d088a97472a685576c";
+    sha256 = "1q716gd7c7jlxzwpq5z4rjj5lsrn71ql2djphccdf9jannllqizn";
   };
   buildInputs = [ cmake sfml ];
   cmakeFlags = [ "-DCMAKE_MODULE_PATH=${sfml}/share/SFML/cmake/Modules/" ];
+
   meta = with stdenv.lib; {
     homepage = http://www.sfml-dev.org/;
     description = "Simple and fast multimedia library";
@@ -22,6 +25,7 @@ stdenv.mkDerivation {
     '';
     license = licenses.zlib;
     maintainers = [ maintainers.jpdoyle ];
-    platforms = platforms.linux;
+
+    platforms = platforms.linux ++ platforms.darwin;
   };
 }
