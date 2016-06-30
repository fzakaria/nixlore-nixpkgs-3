From: "zimbatm" <zimbatm@zimbatm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] hashcat: 2.0.0 -> 3.0.0
Date: Thu, 30 Jun 2016 15:22:14 +0000
Message-ID: <16623.patch.9c7459960192@nixpkgs.nixlore.dev>
In-Reply-To: <16623@nixpkgs.nixlore.dev>
References: <16623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16623/commits/9c74599601924faf2ebcbb41212c4b1b333a345b
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OpenCL is now a requirement.

If you see a `ERROR: clGetPlatformIDs() : -1001 : CL_UNKNOWN_ERROR`
error it's because `/etc/OpenCL/vendors` is missing.
---
 pkgs/tools/security/hashcat/default.nix | 52 +++++++++++++------------
 1 file changed, 27 insertions(+), 25 deletions(-)

diff --git a/pkgs/tools/security/hashcat/default.nix b/pkgs/tools/security/hashcat/default.nix
index fdd49cc3c271..8824567684c3 100644
--- a/pkgs/tools/security/hashcat/default.nix
+++ b/pkgs/tools/security/hashcat/default.nix
@@ -1,40 +1,42 @@
-{ stdenv, fetchurl, gmp }:
+{ stdenv, lib, fetchFromGitHub
+, coreutils, gmp, opencl-headers, opencl-icd, makeWrapper
+}:
 
-assert stdenv.isLinux;
-
-let
-  bits = if stdenv.system == "x86_64-linux" then "64" else "32";
-in
 stdenv.mkDerivation rec {
   name    = "hashcat-${version}";
-  version = "2.00";
+  version = "3.00";
 
-  src = fetchurl {
-    name = "${name}.tar.gz";
-    url = "https://codeload.github.com/hashcat/hashcat/tar.gz/${version}";
-    sha256 = "0i2l4i1jkdhj9bkvycgd2nf809kki3jp83y0vrd4iwsdbbbyc9b3";
+  src = fetchFromGitHub {
+    owner  = "hashcat";
+    repo   = "hashcat";
+    rev    = "v${version}";
+    sha256 = "1rjy5p41g3l51s4aiv94ks7ghrhdh2209dw8gyv9cv3zii0ki545";
   };
 
-  buildInputs = [ gmp ];
+  buildInputs = [ coreutils gmp opencl-headers opencl-icd makeWrapper ];
 
-  buildFlags = [ "posix${bits}" ]
-    ++ stdenv.lib.optionals (bits == "64") [ "posixXOP" "posixAVX" ];
+  buildPhase = ''
+    # Set the PREFIX here to work around a bug in hashcat.
+    # See https://github.com/hashcat/hashcat/issues/399
+    make PREFIX=$out
+  '';
 
-  # Upstream Makefile doesn't have 'install' target
   installPhase = ''
-    mkdir -p $out/bin $out/libexec
-    cp -R * $out/libexec
+    make install PREFIX=$out
+    wrapProgram $out/bin/hashcat \
+      --prefix LD_LIBRARY_PATH : "${opencl-icd}/lib"
 
-    ln -s $out/libexec/hashcat-cli${bits}.bin $out/bin/hashcat
-    ln -s $out/libexec/hashcat-cliXOP.bin $out/bin/hashcat-xop
-    ln -s $out/libexec/hashcat-cliAVX.bin $out/bin/hashcat-avx
+    mkdir -p $doc/share
+    mv $out/share/doc $doc/share
   '';
 
-  meta = {
+  outputs = [ "out" "doc" ];
+
+  meta = with lib; {
     description = "Fast password cracker";
-    homepage    = "http://hashcat.net/hashcat/";
-    license     = stdenv.lib.licenses.mit;
-    platforms   = stdenv.lib.platforms.linux;
-    maintainers = [ stdenv.lib.maintainers.thoughtpolice ];
+    homepage    = http://hashcat.net/hashcat/;
+    license     = licenses.mit;
+    platforms   = platforms.linux;
+    maintainers = with maintainers; [ thoughtpolice zimbatm ];
   };
 }
