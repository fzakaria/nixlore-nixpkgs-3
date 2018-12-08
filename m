From: "Tom Bereknyei" <tom@rebelliondefense.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/21] Clean up extension implementation.
Date: Sat, 08 Dec 2018 09:27:34 +0000
Message-ID: <51721.patch.bd1903d422b5@nixpkgs.nixlore.dev>
In-Reply-To: <51721@nixpkgs.nixlore.dev>
References: <51721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51721/commits/bd1903d422b53527aef992998f69fbcec3a4424e
X-GitHub-Login: tomberek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/text/gawk/gawkextlib.nix | 19 +++++++------------
 pkgs/tools/text/gawk/setup-hook.sh  |  1 +
 pkgs/top-level/all-packages.nix     |  7 ++++---
 3 files changed, 12 insertions(+), 15 deletions(-)
 create mode 100644 pkgs/tools/text/gawk/setup-hook.sh

diff --git a/pkgs/tools/text/gawk/gawkextlib.nix b/pkgs/tools/text/gawk/gawkextlib.nix
index 33133e2840e0..bad399479b1e 100644
--- a/pkgs/tools/text/gawk/gawkextlib.nix
+++ b/pkgs/tools/text/gawk/gawkextlib.nix
@@ -1,4 +1,4 @@
-{ stdenv, fetchgit, writeText, pkgconfig, autoreconfHook, autoconf, automake
+{ stdenv, recurseIntoAttrs, fetchgit, writeText, pkgconfig, autoreconfHook, autoconf, automake
 , libtool, texinfo, gettext, gawk, rapidjson, gd, shapelib, libharu, lmdb, gmp
 , glibcLocales, mpfr, more, postgresql, hiredis, expat, tre, makeWrapper
 }:
@@ -18,12 +18,8 @@ let
       nativeBuildInputs =
         [ autoconf automake libtool autoreconfHook pkgconfig texinfo gettext ];
 
-      buildInputs = [
-        gawk
-        gawkextlib
-        #rapidjson gd shapelib libharu
-        #lmdb gmp mpfr postgresql hiredis expat tre
-      ] ++ extraDeps;
+      buildInputs = [ gawk gawkextlib ] ++ extraDeps;
+
       configureFlags = [
         "--with-gawkextlib=${gawkextlib}/lib/"
         "LDFLAGS=-L${gawkextlib}/lib"
@@ -33,6 +29,7 @@ let
         cd ${extension}
       '';
       installPhase = ''
+        runHook preInstall
         mkdir -p $out/lib
         cp ./.libs/* $out/lib
         runHook postInstall
@@ -42,9 +39,7 @@ let
       preCheck = ''
         AWKLIBPATH=${gawk}/lib/gawk
       '';
-      setupHook = writeText "setupHook.sh" ''
-        export AWKLIBPATH="''${AWKLIBPATH-}''${AWKLIBPATH:+:}"@out@/lib
-      '';
+      setupHook = ./setup-hook.sh;
 
       doCheck = stdenv.isLinux;
 
@@ -71,10 +66,10 @@ let
       cp ../lib/gawkextlib.h $out/lib/.
     '';
   });
-in {
+in recurseIntoAttrs {
 
   # callPackage injects extra items into the root attrSet
-  full = {
+  extensions = {
     inherit gawkextlib;
 
     abort       = buildGawkextlibExtension "abort"       [              ];
diff --git a/pkgs/tools/text/gawk/setup-hook.sh b/pkgs/tools/text/gawk/setup-hook.sh
new file mode 100644
index 000000000000..b2e6ba813473
--- /dev/null
+++ b/pkgs/tools/text/gawk/setup-hook.sh
@@ -0,0 +1 @@
+export AWKLIBPATH="${AWKLIBPATH-}${AWKLIBPATH:+:}"@out@/lib
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 5a43c33855b2..6d714d263b6d 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3394,10 +3394,11 @@ in
   };
 
   gawk-with-extensions = callPackage ../tools/text/gawk/gawk-with-extensions.nix {
-    inherit gawk;
-    extensions = builtins.attrValues gawkextlib-extensions.full;
+    extensions = let
+      gawkextlib = callPackage ../tools/text/gawk/gawkextlib.nix {};
+      in
+        builtins.attrValues gawkextlib.extensions;
   };
-  gawkextlib-extensions = callPackage ../tools/text/gawk/gawkextlib.nix {};
 
   gawkInteractive = appendToName "interactive"
     (gawk.override { interactive = true; });
