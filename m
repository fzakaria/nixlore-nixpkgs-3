From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] hmetis package
Date: Sun, 01 Jul 2018 13:25:10 +0000
Message-ID: <42745.c401606733@nixpkgs.nixlore.dev>
In-Reply-To: <42745@nixpkgs.nixlore.dev>
References: <42745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42745#issuecomment-401606733
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here, use this diff to also compile the manual and install the static library (removes some trailing whitespace as well):
```diff
diff --git a/pkgs/applications/science/math/hmetis/default.nix b/pkgs/applications/science/math/hmetis/default.nix
index 76c98920240..9eab9ca3999 100644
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
```

Then the only thing I see left to do is squash all commits into one.
