From: "Danny Wilson" <danny@decube.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 28/28] Doxygen: fix build on SmartOS
Date: Wed, 27 Aug 2014 14:49:00 +0000
Message-ID: <3816.patch.9664c7e7a1e0@nixpkgs.nixlore.dev>
In-Reply-To: <3816@nixpkgs.nixlore.dev>
References: <3816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3816/commits/9664c7e7a1e0ee3fc0a9cb6de0ea661d1b66c800
X-GitHub-Login: vizanto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/documentation/doxygen/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/tools/documentation/doxygen/default.nix b/pkgs/development/tools/documentation/doxygen/default.nix
index 54509178b1a1..ed141a39ac21 100644
--- a/pkgs/development/tools/documentation/doxygen/default.nix
+++ b/pkgs/development/tools/documentation/doxygen/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, fetchurl, perl, python, flex, bison, qt4 }:
+{ stdenv, fetchurl, perl, python, flex, bison, qt4, libiconv }:
 
 let
   name = "doxygen-1.8.6";
@@ -15,12 +15,14 @@ stdenv.mkDerivation {
 
   buildInputs =
     [ perl python flex bison ]
+    ++ stdenv.lib.optional stdenv.isSunOS libiconv
     ++ stdenv.lib.optional (qt4 != null) qt4;
 
   prefixKey = "--prefix ";
 
   configureFlags =
     [ "--dot dot" ]
+    ++ stdenv.lib.optional stdenv.isSunOS "--install install"
     ++ stdenv.lib.optional (qt4 != null) "--with-doxywizard";
 
   preConfigure =
