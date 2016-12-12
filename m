From: "Daiderd Jordan" <daiderd@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] darwin.stdenv: use libarchive without lzo and openssl to bootstrap clang
Date: Mon, 12 Dec 2016 15:08:04 +0000
Message-ID: <21101.patch.c1e3237e1e70@nixpkgs.nixlore.dev>
In-Reply-To: <21101@nixpkgs.nixlore.dev>
References: <21101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21101/commits/c1e3237e1e706a79ad51112aed5a5438769b3735
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/libarchive/default.nix          | 42 ++++++++++++-------
 pkgs/top-level/all-packages.nix               | 36 ++++++++++++++--
 2 files changed, 61 insertions(+), 17 deletions(-)

diff --git a/pkgs/development/libraries/libarchive/default.nix b/pkgs/development/libraries/libarchive/default.nix
index 3ee35e5bf576..49bd788b4322 100644
--- a/pkgs/development/libraries/libarchive/default.nix
+++ b/pkgs/development/libraries/libarchive/default.nix
@@ -1,11 +1,16 @@
-{
-  fetchurl, stdenv, pkgconfig,
-  acl, attr, bzip2, e2fsprogs, libxml2, lzo, openssl, sharutils, xz, zlib,
+{ fetchurl, stdenv, pkgconfig
+, acl, attr, bzip2, e2fsprogs, sharutils, xz, zlib
 
   # Optional but increases closure only negligibly.
-  xarSupport ? true,
+, withLzo ? true, lzo ? null
+, withOpenssl ? true, openssl ? null
+, xarSupport ? true, libxml2 ? null
 }:
 
+with stdenv.lib;
+
+assert withLzo -> lzo != null;
+assert withOpenssl -> openssl != null;
 assert xarSupport -> libxml2 != null;
 
 stdenv.mkDerivation rec {
@@ -20,23 +25,32 @@ stdenv.mkDerivation rec {
   outputs = [ "out" "lib" "dev" ];
 
   nativeBuildInputs = [ pkgconfig ];
-  buildInputs = [ sharutils zlib bzip2 openssl xz lzo ]
-    ++ stdenv.lib.optionals stdenv.isLinux [ e2fsprogs attr acl ]
-    ++ stdenv.lib.optional xarSupport libxml2;
+
+  buildInputs = [ sharutils zlib bzip2 xz ]
+    ++ optionals stdenv.isLinux [ e2fsprogs attr acl ]
+    ++ optional withLzo lzo
+    ++ optional withOpenssl openssl
+    ++ optional xarSupport libxml2;
 
   # Without this, pkgconfig-based dependencies are unhappy
   propagatedBuildInputs = stdenv.lib.optionals stdenv.isLinux [ attr acl ];
 
-  configureFlags = stdenv.lib.optional (!xarSupport) "--without-xml2";
+  configureFlags = []
+    ++ optional (!withLzo) "--without-lzo"
+    ++ optional (!withOpenssl) "--without-openssl"
+    ++ optional (!xarSupport) "--without-xml2";
 
-  preBuild = if stdenv.isCygwin then ''
+  preBuild = optionalString stdenv.isCygwin ''
     echo "#include <windows.h>" >> config.h
-  '' else null;
+  '';
 
   preFixup = ''
+  '' + optionalString withLzo ''
     sed -i $lib/lib/libarchive.la \
-      -e 's|-lcrypto|-L${openssl.out}/lib -lcrypto|' \
       -e 's|-llzo2|-L${lzo}/lib -llzo2|'
+  '' + optionalString withOpenssl ''
+    sed -i $lib/lib/libarchive.la \
+      -e 's|-lcrypto|-L${openssl.out}/lib -lcrypto|
   '';
 
   meta = {
@@ -47,8 +61,8 @@ stdenv.mkDerivation rec {
       compressed with gzip, bzip2, lzma, xz, ...
     '';
     homepage = http://libarchive.org;
-    license = stdenv.lib.licenses.bsd3;
-    platforms = with stdenv.lib.platforms; all;
-    maintainers = with stdenv.lib.maintainers; [ jcumming ];
+    license = licenses.bsd3;
+    platforms = platforms.all;
+    maintainers = with maintainers; [ jcumming lnl7 ];
   };
 }
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 1aab12d22887..3f011cfbfb1f 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -5127,9 +5127,39 @@ in
     inherit (stdenvAdapters) overrideCC;
   };
 
-  llvmPackages_37 = callPackage ../development/compilers/llvm/3.7 {
-    inherit (stdenvAdapters) overrideCC;
-  };
+  llvmPackages_37 =
+    let
+
+      libxml2Boot = callPackage ../development/libraries/libxml2 { pythonSupport = false; };
+
+      libarchiveBoot = callPackage ../development/libraries/libarchive {
+        withLzo = false;
+        withOpenssl = false;
+        xarSupport = false;
+      };
+
+      cmakeBoot = callPackage ../development/tools/build-managers/cmake {
+        libarchive = libarchiveBoot;
+        useCurl = false;
+        wantPS = stdenv.isDarwin;
+        inherit (darwin) ps;
+      };
+
+      # This is used to bootstrap clang, don't use this as a runtime dependency.
+      python27Boot = callPackage ../development/interpreters/python/cpython/2.7/boot.nix {
+        self = python27Boot;
+        inherit (darwin) CF configd;
+      };
+
+      llvmPackages = callPackage ../development/compilers/llvm/3.7 {
+        cmake = cmakeBoot;
+        libxml2 = libxml2Boot;
+        python2 = python27Boot;
+        inherit (stdenvAdapters) overrideCC;
+      };
+
+    in
+      llvmPackages;
 
   llvmPackages_38 = callPackage ../development/compilers/llvm/3.8 {
     inherit (stdenvAdapters) overrideCC;
