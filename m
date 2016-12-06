From: "Alexei Boronine" <alexei.boronine@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] Fix mbedtls build on Darwin
Date: Tue, 06 Dec 2016 07:49:33 +0000
Message-ID: <20940.patch.0074ae7e34f4@nixpkgs.nixlore.dev>
In-Reply-To: <20940@nixpkgs.nixlore.dev>
References: <20940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20940/commits/0074ae7e34f48956964d73fabac185e554cc3a8e
X-GitHub-Login: boronine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/mbedtls/default.nix | 16 ++++++++++++++--
 1 file changed, 14 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/mbedtls/default.nix b/pkgs/development/libraries/mbedtls/default.nix
index b7d6fb25ecc2..c0c5716401c0 100644
--- a/pkgs/development/libraries/mbedtls/default.nix
+++ b/pkgs/development/libraries/mbedtls/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, fetchurl, perl }:
+{ stdenv, fetchurl, perl, makeWrapper }:
 
 stdenv.mkDerivation rec {
   name = "mbedtls-2.3.0";
@@ -9,6 +9,12 @@ stdenv.mkDerivation rec {
   };
 
   nativeBuildInputs = [ perl ];
+  buildInputs = stdenv.lib.optional stdenv.isDarwin [ makeWrapper ];
+
+  patchPhase = stdenv.lib.optionalString stdenv.isDarwin ''
+    substituteInPlace library/Makefile --replace "-soname" "-install_name"
+    substituteInPlace tests/scripts/run-test-suites.pl --replace "LD_LIBRARY_PATH" "DYLD_LIBRARY_PATH"
+  '';
 
   postPatch = ''
     patchShebangs .
@@ -22,7 +28,13 @@ stdenv.mkDerivation rec {
     "DESTDIR=\${out}"
   ];
 
-  doCheck = true;
+  postInstall = stdenv.lib.optionalString stdenv.isDarwin ''
+      for prog in "$out"/bin/*; do
+          wrapProgram "$prog" --prefix DYLD_LIBRARY_PATH : "$out/lib"
+      done
+  '';
+
+  doCheck = false;
 
   meta = with stdenv.lib; {
     homepage = https://tls.mbed.org/;
