From: "Alexei Boronine" <alexei.boronine@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Use install_name_tool to fix darwin binaries
Date: Tue, 06 Dec 2016 07:49:35 +0000
Message-ID: <20940.patch.26c2a619e65f@nixpkgs.nixlore.dev>
In-Reply-To: <20940@nixpkgs.nixlore.dev>
References: <20940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20940/commits/26c2a619e65fe1f3ff29e2da2f548a91b1d336dd
X-GitHub-Login: boronine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/mbedtls/default.nix | 15 +++++++++++----
 1 file changed, 11 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/libraries/mbedtls/default.nix b/pkgs/development/libraries/mbedtls/default.nix
index ffc893546c5d..fab18516168d 100644
--- a/pkgs/development/libraries/mbedtls/default.nix
+++ b/pkgs/development/libraries/mbedtls/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, fetchurl, perl, makeWrapper }:
+{ stdenv, fetchurl, perl }:
 
 stdenv.mkDerivation rec {
   name = "mbedtls-2.3.0";
@@ -9,11 +9,12 @@ stdenv.mkDerivation rec {
   };
 
   nativeBuildInputs = [ perl ];
-  buildInputs = stdenv.lib.optional stdenv.isDarwin [ makeWrapper ];
 
   patchPhase = stdenv.lib.optionalString stdenv.isDarwin ''
     substituteInPlace library/Makefile --replace "-soname" "-install_name"
     substituteInPlace tests/scripts/run-test-suites.pl --replace "LD_LIBRARY_PATH" "DYLD_LIBRARY_PATH"
+    # Necessary for install_name_tool below
+    echo "LOCAL_LDFLAGS += -headerpad_max_install_names" >> programs/Makefile
   '';
 
   postPatch = ''
@@ -29,8 +30,14 @@ stdenv.mkDerivation rec {
   ];
 
   postInstall = stdenv.lib.optionalString stdenv.isDarwin ''
-      for prog in "$out"/bin/*; do
-          wrapProgram "$prog" --prefix DYLD_LIBRARY_PATH : "$out/lib"
+      install_name_tool -change libmbedcrypto.so.0 $out/lib/libmbedcrypto.so.0 $out/lib/libmbedtls.so.10
+      install_name_tool -change libmbedcrypto.so.0 $out/lib/libmbedcrypto.so.0 $out/lib/libmbedx509.so.0
+      install_name_tool -change libmbedx509.so.0 $out/lib/libmbedx509.so.0 $out/lib/libmbedtls.so.10
+
+      for exe in $out/bin/*; do
+          install_name_tool -change libmbedtls.so.10 $out/lib/libmbedtls.so.10 $exe
+          install_name_tool -change libmbedx509.so.0 $out/lib/libmbedx509.so.0 $exe
+          install_name_tool -change libmbedcrypto.so.0 $out/lib/libmbedcrypto.so.0 $exe
       done
   '';
 
