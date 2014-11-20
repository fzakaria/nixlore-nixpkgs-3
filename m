From: "Boris Sukholitko" <boriss@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libdwarf: upgrade to the latest version
Date: Thu, 20 Nov 2014 16:01:07 +0000
Message-ID: <5065.patch.4c9c9c394fde@nixpkgs.nixlore.dev>
In-Reply-To: <5065@nixpkgs.nixlore.dev>
References: <5065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5065/commits/4c9c9c394fde974d354e8b9dbd01cac33b8f4513
X-GitHub-Login: bosu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also build and export dwarfdump, dwarfdump2 utilities.
---
 .../libraries/libdwarf/default.nix            | 24 +++++++++++--------
 1 file changed, 14 insertions(+), 10 deletions(-)

diff --git a/pkgs/development/libraries/libdwarf/default.nix b/pkgs/development/libraries/libdwarf/default.nix
index 44eec24cb41d..295fcbc1da91 100644
--- a/pkgs/development/libraries/libdwarf/default.nix
+++ b/pkgs/development/libraries/libdwarf/default.nix
@@ -1,27 +1,31 @@
 { stdenv, fetchurl, libelf }:
 
 stdenv.mkDerivation rec {
-  name = "libdwarf-20121130";
+  name = "libdwarf-20140805";
   
   src = fetchurl {
-    url = http://reality.sgiweb.org/davea/libdwarf-20121130.tar.gz;
-    sha256 = "1nfdfn5xf3n485pvpb853awyxxnvrg207i0wmrr7bhk8fcxdxbn0";
+    url = "http://www.prevanders.net/${name}.tar.gz";
+    sha256 = "1z5xz0w1yvk8swcqzx4dvnig94j51pns39jmipv5rl20qahik0nl";
   };
 
-  configureFlags = " --enable-shared --disable-nonshared";
+  configureFlags = "--enable-shared";
 
-  preConfigure = ''
-    cd libdwarf
+  preBuild = ''
+    export LD_LIBRARY_PATH=`pwd`/libdwarf
   '';
+
   buildInputs = [ libelf ];
 
   installPhase = ''
-    mkdir -p $out/lib $out/include
-    cp libdwarf.so $out/lib
-    cp libdwarf.h dwarf.h $out/include
+    mkdir -p $out/lib $out/include $out/bin
+    cp ./dwarfdump2/dwarfdump $out/bin/dwarfdump2
+    cp ./dwarfdump/dwarfdump $out/bin/dwarfdump
+    cp libdwarf/libdwarf.so $out/lib
+    cp libdwarf/libdwarf.h libdwarf/dwarf.h $out/include
   '';
 
   meta = {
-    homepage = http://reality.sgiweb.org/davea/dwarf.html;
+    homepage = http://www.prevanders.net/dwarf.html;
+    license = stdenv.lib.licenses.gpl2;
   };
 }
