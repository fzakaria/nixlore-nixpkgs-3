From: "Michael Gough" <innovative.engineer@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/17] build docs and install library
Date: Thu, 28 Jun 2018 21:19:24 +0000
Message-ID: <42745.patch.f5a1cd535ee0@nixpkgs.nixlore.dev>
In-Reply-To: <42745@nixpkgs.nixlore.dev>
References: <42745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42745/commits/f5a1cd535ee0dd4d9a81367f8896afa76cb8746b
X-GitHub-Login: fragamus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../science/math/hmetis/default.nix           | 20 ++++++++++++-------
 1 file changed, 13 insertions(+), 7 deletions(-)

diff --git a/pkgs/applications/science/math/hmetis/default.nix b/pkgs/applications/science/math/hmetis/default.nix
index 76c989202404..9eab9ca39992 100644
--- a/pkgs/applications/science/math/hmetis/default.nix
+++ b/pkgs/applications/science/math/hmetis/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, fetchurl }:
+{ stdenv, fetchurl, ghostscript }:
 
 stdenv.mkDerivation rec {
   name = "hmetis-${version}";
@@ -9,10 +9,12 @@ stdenv.mkDerivation rec {
     sha256 = "e835a098c046e9c26cecb8addfea4d18ff25214e49585ffd87038e72819be7e1";
   };
 
+  nativeBuildInputs = [ ghostscript ];
+
   binaryFiles = "hmetis khmetis shmetis";
 
   patchPhase = ''
-    for binaryfile in $binaryFiles; do 
+    for binaryfile in $binaryFiles; do
       patchelf \
         --set-interpreter ${stdenv.glibc}/lib/ld-linux.so.2 \
         --set-rpath ${stdenv.glibc}/lib \
@@ -20,16 +22,20 @@ stdenv.mkDerivation rec {
     done
   '';
 
+  buildPhase = ''
+    gs -sOutputFile=manual.pdf -sDEVICE=pdfwrite -SNOPAUSE -dBATCH manual.ps
+  '';
+
   installPhase = ''
-    mkdir -p $out/bin
-    for binaryfile in $binaryFiles; do 
-      mv $binaryfile $out/bin
-    done
+    mkdir -p $out/bin $out/share/doc/hmetis $out/lib
+    mv $binaryFiles $out/bin
+    mv manual.pdf $out/share/doc/hmetis
+    mv libhmetis.a $out/lib
   '';
 
   meta = with stdenv.lib; {
     description = "hMETIS is a set of programs for partitioning hypergraphs";
-    homepage = http://glaros.dtc.umn.edu/gkhome/metis/hmetis/overview;  
+    homepage = http://glaros.dtc.umn.edu/gkhome/metis/hmetis/overview;
     license = licenses.unfree;
     platforms = [ "i686-linux" "x86_64-linux" ];
   };
