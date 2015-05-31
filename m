From: "William A. Kennington III" <william@wkennington.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/10] linux/make-bootstrap-tools: Only copy needed runtime libraries for tools inside of bootstrap tools
Date: Sun, 31 May 2015 02:30:25 +0000
Message-ID: <8081.patch.491b6845f93d@nixpkgs.nixlore.dev>
In-Reply-To: <8081@nixpkgs.nixlore.dev>
References: <8081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8081/commits/491b6845f93d66f3fe2d8bd0903ac0b2868b02e5
X-GitHub-Login: wkennington
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This makes it easier to add tools in the future and helps to minimize
the amount of included libraries to the minimum without breaking
executables.
---
 pkgs/stdenv/linux/make-bootstrap-tools.nix | 27 ++++++++++++++--------
 1 file changed, 18 insertions(+), 9 deletions(-)

diff --git a/pkgs/stdenv/linux/make-bootstrap-tools.nix b/pkgs/stdenv/linux/make-bootstrap-tools.nix
index 6bd67d8c7a01..24616daefc01 100644
--- a/pkgs/stdenv/linux/make-bootstrap-tools.nix
+++ b/pkgs/stdenv/linux/make-bootstrap-tools.nix
@@ -78,9 +78,7 @@ rec {
         cp -d ${patch}/bin/* $out/bin
         cp ${patchelf}/bin/* $out/bin
         cp ${curl-light}/bin/curl $out/bin
-        cp -d ${curl-light}/lib/libcurl* $out/lib
 
-        cp -d ${gnugrep.pcre}/lib/libpcre*.so* $out/lib # needed by grep
 
         # Copy what we need of GCC.
         cp -d ${gcc.cc}/bin/gcc $out/bin
@@ -105,17 +103,28 @@ rec {
         rm -rf $out/include/c++/*/ext/pb_ds
         rm -rf $out/include/c++/*/ext/parallel
 
-        cp -d ${gmpxx}/lib/libgmp*.so* $out/lib
-        cp -d ${mpfr}/lib/libmpfr*.so* $out/lib
-        cp -d ${libmpc}/lib/libmpc*.so* $out/lib
-        cp -d ${zlib}/lib/libz.so* $out/lib
-        cp -d ${libelf}/lib/libelf.so* $out/lib
-
         # Copy binutils.
         for i in as ld ar ranlib nm strip readelf objdump; do
           cp ${binutils}/bin/$i $out/bin
         done
-        cp -d ${binutils}/lib/lib*.so* $out/lib
+
+        # Copy all of the needed libraries for the binaries
+        for BIN in $(find $out/bin -type f); do
+          echo "Copying libs for bin $BIN"
+          LDD="$(ldd $BIN)" || continue
+          LIBS="$(echo "$LDD" | awk '{print $3}' | sed '/^$/d')"
+          for LIB in $LIBS; do
+            [ ! -f "$out/lib/$(basename $LIB)" ] && cp -pdv $LIB $out/lib
+            while [ "$(readlink $LIB)" != "" ]; do
+              LINK="$(readlink $LIB)"
+              if [ "${LINK:0:1}" != "/" ]; then
+                LINK="$(dirname $LIB)/$LINK"
+              fi
+              LIB="$LINK"
+              [ ! -f "$out/lib/$(basename $LIB)" ] && cp -pdv $LIB $out/lib
+            done
+          done
+        done
 
         chmod -R u+w $out
 
