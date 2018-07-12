From: "Daiderd Jordan" <daiderd@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python: enable optimizations
Date: Thu, 12 Jul 2018 22:15:25 +0000
Message-ID: <43442.patch.40d8a4b9f4e0@nixpkgs.nixlore.dev>
In-Reply-To: <43442@nixpkgs.nixlore.dev>
References: <43442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43442/commits/40d8a4b9f4e0050dbddf3993255a78109f3eb90b
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../interpreters/python/cpython/2.7/default.nix    |  1 +
 .../interpreters/python/cpython/3.4/default.nix    |  7 +++++--
 .../interpreters/python/cpython/3.5/default.nix    |  7 +++++--
 .../interpreters/python/cpython/3.6/default.nix    | 14 +++++++++-----
 .../interpreters/python/cpython/3.7/default.nix    |  7 +++++--
 5 files changed, 25 insertions(+), 11 deletions(-)

diff --git a/pkgs/development/interpreters/python/cpython/2.7/default.nix b/pkgs/development/interpreters/python/cpython/2.7/default.nix
index cd1a0fc6e18f..442686050317 100644
--- a/pkgs/development/interpreters/python/cpython/2.7/default.nix
+++ b/pkgs/development/interpreters/python/cpython/2.7/default.nix
@@ -124,6 +124,7 @@ let
     '';
 
   configureFlags = [
+    "--enable-optimizations"
     "--enable-shared"
     "--with-threads"
     "--enable-unicode=ucs${toString ucsEncoding}"
diff --git a/pkgs/development/interpreters/python/cpython/3.4/default.nix b/pkgs/development/interpreters/python/cpython/3.4/default.nix
index 7da2cfdd1527..60ec4440b2b2 100644
--- a/pkgs/development/interpreters/python/cpython/3.4/default.nix
+++ b/pkgs/development/interpreters/python/cpython/3.4/default.nix
@@ -1,6 +1,7 @@
 { stdenv, fetchurl, fetchpatch
 , bzip2
 , expat
+, llvm
 , libffi
 , gdbm
 , lzma
@@ -36,8 +37,9 @@ let
 
   buildInputs = filter (p: p != null) [
     zlib bzip2 expat lzma libffi gdbm sqlite readline ncurses openssl ]
-    ++ optionals x11Support [ tcl tk libX11 xproto ]
-    ++ optionals stdenv.isDarwin [ CF configd ];
+    ++ optional stdenv.cc.isClang llvm
+    ++ optionals stdenv.isDarwin [ CF configd ]
+    ++ optionals x11Support [ tcl tk libX11 xproto ];
 
   hasDistutilsCxxPatch = !(stdenv.cc.isGNU or false);
 
@@ -103,6 +105,7 @@ in stdenv.mkDerivation {
   LIBS="${optionalString (!stdenv.isDarwin) "-lcrypt"} ${optionalString (ncurses != null) "-lncurses"}";
 
   configureFlags = [
+    "--enable-optimizations"
     "--enable-shared"
     "--with-threads"
     "--without-ensurepip"
diff --git a/pkgs/development/interpreters/python/cpython/3.5/default.nix b/pkgs/development/interpreters/python/cpython/3.5/default.nix
index 434c23382709..599db38bcd5f 100644
--- a/pkgs/development/interpreters/python/cpython/3.5/default.nix
+++ b/pkgs/development/interpreters/python/cpython/3.5/default.nix
@@ -3,6 +3,7 @@
 , expat
 , libffi
 , gdbm
+, llvm
 , lzma
 , ncurses
 , openssl
@@ -36,8 +37,9 @@ let
 
   buildInputs = filter (p: p != null) [
     zlib bzip2 expat lzma libffi gdbm sqlite readline ncurses openssl ]
-    ++ optionals x11Support [ tcl tk libX11 xproto ]
-    ++ optionals stdenv.isDarwin [ CF configd ];
+    ++ optional stdenv.cc.isClang llvm
+    ++ optionals stdenv.isDarwin [ CF configd ]
+    ++ optionals x11Support [ tcl tk libX11 xproto ];
 
   hasDistutilsCxxPatch = !(stdenv.cc.isGNU or false);
 
@@ -103,6 +105,7 @@ in stdenv.mkDerivation {
   LIBS="${optionalString (!stdenv.isDarwin) "-lcrypt"} ${optionalString (ncurses != null) "-lncurses"}";
 
   configureFlags = [
+    "--enable-optimizations"
     "--enable-shared"
     "--with-threads"
     "--without-ensurepip"
diff --git a/pkgs/development/interpreters/python/cpython/3.6/default.nix b/pkgs/development/interpreters/python/cpython/3.6/default.nix
index fc68aae1c045..4b744f6f4793 100644
--- a/pkgs/development/interpreters/python/cpython/3.6/default.nix
+++ b/pkgs/development/interpreters/python/cpython/3.6/default.nix
@@ -4,6 +4,7 @@
 , expat
 , libffi
 , gdbm
+, llvm
 , lzma
 , ncurses
 , openssl
@@ -35,9 +36,11 @@ let
   sitePackages = "lib/${libPrefix}/site-packages";
 
   buildInputs = filter (p: p != null) [
-    zlib bzip2 expat lzma libffi gdbm sqlite readline ncurses openssl ]
-    ++ optionals x11Support [ tcl tk libX11 xproto ]
-    ++ optionals stdenv.isDarwin [ CF configd ];
+    zlib bzip2 expat lzma libffi gdbm sqlite readline ncurses openssl
+  ]
+    ++ optional stdenv.cc.isClang llvm
+    ++ optionals stdenv.isDarwin [ CF configd ]
+    ++ optionals x11Support [ tcl tk libX11 xproto ];
 
   nativeBuildInputs =
     optional (stdenv.hostPlatform != stdenv.buildPlatform) buildPackages.python3;
@@ -105,11 +108,12 @@ in stdenv.mkDerivation {
   LIBS="${optionalString (!stdenv.isDarwin) "-lcrypt"} ${optionalString (ncurses != null) "-lncurses"}";
 
   configureFlags = [
+    "--enable-optimizations"
     "--enable-shared"
-    "--with-threads"
-    "--without-ensurepip"
     "--with-system-expat"
     "--with-system-ffi"
+    "--with-threads"
+    "--without-ensurepip"
   ] ++ optionals (stdenv.hostPlatform != stdenv.buildPlatform) [
     "ac_cv_buggy_getaddrinfo=no"
     # Assume little-endian IEEE 754 floating point when cross compiling
diff --git a/pkgs/development/interpreters/python/cpython/3.7/default.nix b/pkgs/development/interpreters/python/cpython/3.7/default.nix
index 4c84727d3cbc..90f8cd3913e6 100644
--- a/pkgs/development/interpreters/python/cpython/3.7/default.nix
+++ b/pkgs/development/interpreters/python/cpython/3.7/default.nix
@@ -4,6 +4,7 @@
 , expat
 , libffi
 , gdbm
+, llvm
 , lzma
 , ncurses
 , openssl
@@ -36,8 +37,9 @@ let
 
   buildInputs = filter (p: p != null) [
     zlib bzip2 expat lzma libffi gdbm sqlite readline ncurses openssl ]
-    ++ optionals x11Support [ tcl tk libX11 xproto ]
-    ++ optionals stdenv.isDarwin [ CF configd ];
+    ++ optional stdenv.cc.isClang llvm
+    ++ optionals stdenv.isDarwin [ CF configd ]
+    ++ optionals x11Support [ tcl tk libX11 xproto ];
 
 in stdenv.mkDerivation {
   name = "python3-${version}";
@@ -81,6 +83,7 @@ in stdenv.mkDerivation {
   LIBS="${optionalString (!stdenv.isDarwin) "-lcrypt"} ${optionalString (ncurses != null) "-lncurses"}";
 
   configureFlags = [
+    "--enable-optimizations"
     "--enable-shared"
     "--with-threads"
     "--without-ensurepip"
