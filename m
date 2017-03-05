From: "ndowens" <ndowens04@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] s6-portable-utils: removed cross, may be causing issue for Darwin
Date: Sun, 05 Mar 2017 22:40:15 +0000
Message-ID: <23543.patch.237e6dccb2a0@nixpkgs.nixlore.dev>
In-Reply-To: <23543@nixpkgs.nixlore.dev>
References: <23543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23543/commits/237e6dccb2a09ebe28aa7feed72b7061b4ef6cd7
X-GitHub-Login: ndowens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/s6-portable-utils/default.nix | 13 ++++++++++---
 1 file changed, 10 insertions(+), 3 deletions(-)

diff --git a/pkgs/tools/misc/s6-portable-utils/default.nix b/pkgs/tools/misc/s6-portable-utils/default.nix
index 7e81a37cc36c..d0855f24f3ac 100644
--- a/pkgs/tools/misc/s6-portable-utils/default.nix
+++ b/pkgs/tools/misc/s6-portable-utils/default.nix
@@ -1,6 +1,9 @@
 { stdenv, fetchFromGitHub, skalibs, gcc }:
 
 with stdenv.lib;
+let
+  cross = "";
+in
 
 stdenv.mkDerivation rec {
   name = "s6-portable-utils-${version}";
@@ -17,7 +20,12 @@ stdenv.mkDerivation rec {
   
   nativeBuildInputs = []
     ++ optional stdenv.isDarwin gcc;
-    
+  
+  preConfigure = ''
+    substituteInPlace configure \
+      "${cross}" " "
+      '';
+
   configureFlags = [
     "--with-sysdeps=${skalibs}/lib/skalibs/sysdeps"
     "--with-include=${skalibs}/include"
@@ -25,8 +33,7 @@ stdenv.mkDerivation rec {
     "--with-dynlib=${skalibs}/lib"
   ]
   ++ (optional stdenv.isDarwin "--target=${stdenv.system}")
-  ++ (optional stdenv.isDarwin "--with-gcc=${gcc}/bin");
-
+  ;
   meta = {
     homepage = http://www.skarnet.org/software/s6-portable-utils/;
     description = "A set of tiny general Unix utilities optimized for simplicity and small size";
