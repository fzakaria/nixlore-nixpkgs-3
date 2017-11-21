From: "Joerg Thalheim" <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] wimlib: nitpicks
Date: Tue, 21 Nov 2017 13:39:34 +0000
Message-ID: <31898.patch.32ce4707207a@nixpkgs.nixlore.dev>
In-Reply-To: <31898@nixpkgs.nixlore.dev>
References: <31898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31898/commits/32ce4707207a98fcc90e8867f6819ae39689118d
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/archivers/wimlib/default.nix | 28 ++++++++++++-------------
 1 file changed, 13 insertions(+), 15 deletions(-)

diff --git a/pkgs/tools/archivers/wimlib/default.nix b/pkgs/tools/archivers/wimlib/default.nix
index 2faf39b671f3..dbf3d91f37aa 100644
--- a/pkgs/tools/archivers/wimlib/default.nix
+++ b/pkgs/tools/archivers/wimlib/default.nix
@@ -1,4 +1,5 @@
-{ stdenv, lib, fetchurl, pkgs, makeWrapper, bash
+{ stdenv, fetchurl, makeWrapper
+, pkgconfig, openssl, fuse, libxml2
 , cabextract ? null
 , cdrkit ? null
 , mtools ? null
@@ -10,37 +11,34 @@ stdenv.mkDerivation rec {
   version = "1.12.0";
   name = "wimlib-${version}";
 
-  nativeBuildInputs = with pkgs; [ pkgconfig makeWrapper ];
-  buildInputs = with pkgs; [ openssl fuse libxml2 ntfs3g ];
+  nativeBuildInputs = [ pkgconfig makeWrapper ];
+  buildInputs = [ openssl fuse libxml2 ntfs3g ];
 
   src = fetchurl {
     url = "https://wimlib.net/downloads/${name}.tar.gz";
     sha256 = "852cf59d682a91974f715f09fa98cab621b740226adcfea7a42360be0f86464f";
   };
 
- prefixPackages = [ cabextract cdrkit mtools ntfs3g syslinux ];
-
   preBuild = ''
-    substituteInPlace programs/mkwinpeimg.in --replace '/usr/lib/syslinux' "${syslinux}/share/syslinux"
+    substituteInPlace programs/mkwinpeimg.in \
+      --replace '/usr/lib/syslinux' "${syslinux}/share/syslinux"
   '';
 
-  postInstall = ''
+  postInstall = let
+    path = stdenv.lib.makeBinPath  [ cabextract cdrkit mtools ntfs3g syslinux ];
+  in ''
     for prog in $out/bin/*; do
-      wrapProgram $prog --prefix PATH : ${lib.makeBinPath prefixPackages}
+      wrapProgram $prog --prefix PATH : ${path}
     done
   '';
 
   doCheck = true;
 
-  checkPhase = ''
-    patchShebangs tests/
-    for testfile in tests/test-*; do
-      wrapProgram $testfile --prefix PATH : ${lib.makeBinPath prefixPackages}
-    done
-    make check
+  preCheck = ''
+    patchShebangs tests
   '';
 
-  meta = with lib; {
+  meta = with stdenv.lib; {
     homepage = https://wimlib.net;
     description = "A library and program to extract, create, and modify WIM files";
     platforms = platforms.unix;
