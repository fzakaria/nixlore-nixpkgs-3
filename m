From: "Matthew Bauer" <mjbauer95@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/7] nss: fix on darwin
Date: Sun, 19 Nov 2017 00:29:28 +0000
Message-ID: <31809.patch.a4f3941c6fef@nixpkgs.nixlore.dev>
In-Reply-To: <31809@nixpkgs.nixlore.dev>
References: <31809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31809/commits/a4f3941c6fef3a9e563edc01d5d5dfdd34339c93
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/nss/default.nix | 20 ++++++++++++++++----
 1 file changed, 16 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/libraries/nss/default.nix b/pkgs/development/libraries/nss/default.nix
index 5f0918d6451e..6fab928890e4 100644
--- a/pkgs/development/libraries/nss/default.nix
+++ b/pkgs/development/libraries/nss/default.nix
@@ -20,8 +20,11 @@ in stdenv.mkDerivation rec {
 
   propagatedBuildInputs = [ nspr ];
 
-  prePatch = ''
+  prePatch = stdenv.lib.optionalString (!stdenv.isDarwin) ''
     xz -d < ${nssPEM} | patch -p1
+  '' + ''
+substituteInPlace nss/coreconf/Darwin.mk \
+  --replace @executable_path $out/lib
   '';
 
   patches =
@@ -45,8 +48,17 @@ in stdenv.mkDerivation rec {
     "NSS_ENABLE_ECC=1"
     "USE_SYSTEM_ZLIB=1"
     "NSS_USE_SYSTEM_SQLITE=1"
+    "CC=cc"
+    "CCC=c++"
   ] ++ stdenv.lib.optional stdenv.is64bit "USE_64=1";
 
+  preBuild = stdenv.lib.optionalString stdenv.isDarwin ''
+    NIX_LDFLAGS+=" -dylib_file @executable_path/libplc4.dylib:${nspr.out}/lib/libplc4.dylib"
+    NIX_LDFLAGS+=" -dylib_file @executable_path/libplsd4.dylib:${nspr.out}/lib/libplds4.dylib"
+    NIX_LDFLAGS+=" -dylib_file @executable_path/libnspr4.dylib:${nspr.out}/lib/libnspr4.dylib"
+    export NIX_LDFLAGS
+  '';
+
   NIX_CFLAGS_COMPILE = "-Wno-error";
 
   postInstall = ''
@@ -83,14 +95,14 @@ in stdenv.mkDerivation rec {
   '';
 
   postFixup = ''
+    moveToOutput bin "$tools"
+    moveToOutput bin/nss-config "$dev"
+  '' + stdenv.lib.optionalString (!stdenv.isDarwin) ''
     for libname in freebl3 nssdbm3 softokn3
     do
       libfile="$out/lib/lib$libname.so"
       LD_LIBRARY_PATH=$out/lib $out/bin/shlibsign -v -i "$libfile"
     done
-
-    moveToOutput bin "$tools"
-    moveToOutput bin/nss-config "$dev"
     moveToOutput lib/libcrmf.a "$dev" # needed by firefox, for example
     rm "$out"/lib/*.a
   '';
