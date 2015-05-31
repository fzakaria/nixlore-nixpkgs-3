From: "William A. Kennington III" <william@wkennington.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/10] make-bootstrap-tools-cross: Fix the method for determining shared libraries
Date: Sun, 31 May 2015 02:30:32 +0000
Message-ID: <8081.patch.477c83ba640a@nixpkgs.nixlore.dev>
In-Reply-To: <8081@nixpkgs.nixlore.dev>
References: <8081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8081/commits/477c83ba640af6815f2a170804b2e1a99b40267a
X-GitHub-Login: wkennington
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../linux/make-bootstrap-tools-cross.nix      | 45 ++++++++++++++-----
 1 file changed, 34 insertions(+), 11 deletions(-)

diff --git a/pkgs/stdenv/linux/make-bootstrap-tools-cross.nix b/pkgs/stdenv/linux/make-bootstrap-tools-cross.nix
index 8928a3df965f..a2d809150115 100644
--- a/pkgs/stdenv/linux/make-bootstrap-tools-cross.nix
+++ b/pkgs/stdenv/linux/make-bootstrap-tools-cross.nix
@@ -88,6 +88,8 @@ let
   coreutils = pkgs.coreutils.crossDrv;
   busyboxBootstrap = pkgs.busyboxBootstrap.crossDrv;
 
+  readelf = "${binutilsCross}/bin/${selectedCrossSystem.crossSystem.config}-readelf";
+
 in
 
 rec {
@@ -184,21 +186,42 @@ rec {
         done
 
         # Copy all of the needed libraries for the binaries
-        for BIN in $(find $out/bin -type f); do
-          echo "Copying libs for bin $BIN"
-          LDD="$(ldd $BIN)" || continue
-          LIBS="$(echo "$LDD" | awk '{print $3}' | sed '/^$/d')"
+        copy_libs_in_elf() {
+          local BIN=$1
+
+          # Determine what libraries are needed by the elf
+          RELF="$(${readelf} -a $BIN 2>&1)" || continue
+          RPATH="$(echo "$RELF" | grep rpath | sed 's,.*\[\([^]]*\)\].*,\1,')"
+          LIBS="$(echo "$RELF" | grep 'Shared library' | sed 's,.*\[\([^]]*\)\].*,\1,')"
           for LIB in $LIBS; do
-            [ ! -f "$out/lib/$(basename $LIB)" ] && cp -pdv $LIB $out/lib
-            while [ "$(readlink $LIB)" != "" ]; do
-              LINK="$(readlink $LIB)"
-              if [ "${LINK:0:1}" != "/" ]; then
-                LINK="$(dirname $LIB)/$LINK"
+            # Find the libraries on the system
+            for LIBPATH in $(echo "$RPATH" | tr ':' ' '); do
+              if [ -f "$LIBPATH/$LIB" ]; then
+                LIB="$LIBPATH/$LIB"
+                break
+              fi
+            done
+
+            # Copy the library and possibly symlinks
+            while [ ! -f "$out/lib/$(basename $LIB)" ]; do
+              LINK="$(readlink $LIB)" || true
+              if [ -z "$LINK" ]; then
+                cp -pdv $LIB $out/lib
+                copy_libs_in_elf $LIB
+                break
+              else
+                ln -sv "$(basename $LINK)" "$out/lib/$(basename $LIB)"
+                if [ "${LINK:0:1}" != "/" ]; then
+                  LINK="$(dirname $LIB)/$LINK"
+                fi
+                LIB="$LINK"
               fi
-              LIB="$LINK"
-              [ ! -f "$out/lib/$(basename $LIB)" ] && cp -pdv $LIB $out/lib
             done
           done
+        }
+        for BIN in $(find $out/bin -type f); do
+          echo "Copying libs for bin $BIN"
+          copy_libs_in_elf $BIN
         done
 
         chmod -R u+w $out
