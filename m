From: "Michael Gough" <innovative.engineer@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/17] patchelf successful
Date: Thu, 28 Jun 2018 21:19:12 +0000
Message-ID: <42745.patch.566f148127d4@nixpkgs.nixlore.dev>
In-Reply-To: <42745@nixpkgs.nixlore.dev>
References: <42745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42745/commits/566f148127d4ff836fe66797a2054fa0c433fdde
X-GitHub-Login: fragamus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../science/math/hmetis/default.nix           | 40 +++++++++++++------
 pkgs/top-level/all-packages.nix               |  2 +-
 2 files changed, 29 insertions(+), 13 deletions(-)

diff --git a/pkgs/applications/science/math/hmetis/default.nix b/pkgs/applications/science/math/hmetis/default.nix
index 847c7d9a3d3f..94bcf1ef1441 100644
--- a/pkgs/applications/science/math/hmetis/default.nix
+++ b/pkgs/applications/science/math/hmetis/default.nix
@@ -1,25 +1,41 @@
-{ stdenv, fetchurl }:
+{ stdenv, fetchurl, patchelf }:
 
 stdenv.mkDerivation rec {
-  name = "hmetis-${version}";
-  version = "2.10";
+  name = "hmetis-${version}-i686";
+  version = "1.5";
 
-  src = fetchurl {
-    url = "mirror://gnu/hello/${name}.tar.gz";
-    sha256 = "0ssi1wpaf7plaswqqjwigppsg5fyh99vdlb9kzl7c9lng89ndq1i";
+  buildInputs = [ patchelf ];
+
+  hmetissrc = fetchurl {
+    url = "http://glaros.dtc.umn.edu/gkhome/fetch/sw/hmetis/hmetis-${version}-linux.tar.gz";
+    sha256 = "e835a098c046e9c26cecb8addfea4d18ff25214e49585ffd87038e72819be7e1";
   };
+  src = [ hmetissrc ];
+
+  unpackPhase = ''
+    tar xzvf ${hmetissrc} 
+  '';
 
   doCheck = true;
 
+  installPhase = ''
+    mkdir -p $out/bin
+    cp hmetis-${version}-linux/hmetis $out/bin/
+    patchelf --set-interpreter ${stdenv.glibc}/lib/ld-linux.so.2 $out/bin/hmetis
+    patchelf --set-rpath ${stdenv.glibc}/lib $out/bin/hmetis
+    cp hmetis-${version}-linux/khmetis $out/bin/
+    patchelf --set-interpreter ${stdenv.glibc}/lib/ld-linux.so.2 $out/bin/khmetis
+    patchelf --set-rpath ${stdenv.glibc}/lib $out/bin/khmetis
+    cp hmetis-${version}-linux/shmetis $out/bin/
+    patchelf --set-interpreter ${stdenv.glibc}/lib/ld-linux.so.2 $out/bin/shmetis
+    patchelf --set-rpath ${stdenv.glibc}/lib $out/bin/shmetis
+  '';
+
   meta = with stdenv.lib; {
-    description = "A program that produces a familiar, friendly greeting";
-    longDescription = ''
-      GNU Hello is a program that prints "Hello, world!" when you run it.
-      It is fully customizable.
-    '';
+    description = "hMETIS is a set of programs for partitioning hypergraphs";
     homepage = http://www.gnu.org/software/hello/manual/;
     license = licenses.gpl3Plus;
     maintainers = [ maintainers.eelco ];
-    platforms = platforms.all;
+    platforms = [ "i686-linux" "x86_64-linux" ];
   };
 }
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index f99406b23c49..a34fde0ee8ed 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2409,7 +2409,7 @@ with pkgs;
 
   flvstreamer = callPackage ../tools/networking/flvstreamer { };
 
-  hmetis = callPackage ../applications/science/math/hmetis { };
+  hmetis = callPackage_i686 ../applications/science/math/hmetis { };
 
   libbsd = callPackage ../development/libraries/libbsd { };
 
