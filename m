From: "Matthew Bauer" <mjbauer95@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/19] xcbuild: fix toolchain on Linux
Date: Mon, 27 Jun 2016 01:44:26 +0000
Message-ID: <16540.patch.437bdc5e4bc2@nixpkgs.nixlore.dev>
In-Reply-To: <16540@nixpkgs.nixlore.dev>
References: <16540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16540/commits/437bdc5e4bc29baaaa3991e260e5ee40de8f3fa0
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/xcbuild/toolchain.nix | 62 +++++++++++---------
 pkgs/development/tools/xcbuild/wrapper.nix   |  2 +-
 pkgs/top-level/all-packages.nix              |  1 +
 3 files changed, 35 insertions(+), 30 deletions(-)

diff --git a/pkgs/development/tools/xcbuild/toolchain.nix b/pkgs/development/tools/xcbuild/toolchain.nix
index e86536c45983..386f67a9d631 100644
--- a/pkgs/development/tools/xcbuild/toolchain.nix
+++ b/pkgs/development/tools/xcbuild/toolchain.nix
@@ -1,5 +1,5 @@
 {stdenv, writeText, toolchainName, xcbuild
-, cc, llvm, cctools, gcc, bootstrap_cmds, binutils
+, llvm, cctools, gcc, bootstrap_cmds, binutils
 , yacc, flex, m4, unifdef, gperf, indent, ctags, makeWrapper}:
 
 let
@@ -13,7 +13,11 @@ in
 stdenv.mkDerivation {
   name = "nixpkgs.xctoolchain";
   buildInputs = [ xcbuild makeWrapper ];
-  propagatedBuildInputs = [ cc cctools llvm gcc bootstrap_cmds binutils yacc flex m4 unifdef gperf indent ];
+
+  propagatedBuildInputs = [ llvm gcc yacc flex m4 unifdef gperf indent ]
+    ++ stdenv.lib.optionals stdenv.isDarwin [ cctools bootstrap_cmds binutils ];
+  ## cctools should build on Linux but it doesn't currentl
+
   buildCommand = ''
     mkdir -p $out
     plutil -convert xml1 -o $out/ToolchainInfo.plist ${writeText "ToolchainInfo.plist" (builtins.toJSON ToolchainInfo)}
@@ -25,33 +29,12 @@ stdenv.mkDerivation {
 
     mkdir -p $out/usr/bin
     cd $out/usr/bin
-    ln -s ${cc}/bin/cpp
-    ln -s ${cc}/bin/c++
-    ln -s ${cc}/bin/cc
+    ln -s ${stdenv.cc}/bin/cpp
+    ln -s ${stdenv.cc}/bin/c++
+    ln -s ${stdenv.cc}/bin/cc
     ln -s c++ clang++
     ln -s cc clang
 
-    ln -s ${cctools}/bin/ar
-    ln -s ${cctools}/bin/as
-    ln -s ${cctools}/bin/nm
-    ln -s ${cctools}/bin/nmedit
-    ln -s ${cctools}/bin/ld
-    ln -s ${cctools}/bin/libtool
-    ln -s ${cctools}/bin/strings
-    ln -s ${cctools}/bin/strip
-    ln -s ${cctools}/bin/install_name_tool
-    ln -s ${cctools}/bin/bitcode_strip
-    ln -s ${cctools}/bin/codesign_allocate
-    ln -s ${cctools}/bin/dsymutil
-    ln -s ${cctools}/bin/dyldinfo
-    ln -s ${cctools}/bin/otool
-    ln -s ${cctools}/bin/unwinddump
-    ln -s ${cctools}/bin/size
-    ln -s ${cctools}/bin/segedit
-    ln -s ${cctools}/bin/pagestuff
-    ln -s ${cctools}/bin/ranlib
-    ln -s ${cctools}/bin/redo_prebinding
-
     ln -s ${llvm}/bin/llvm-cov
     ln -s ${llvm}/bin/llvm-dsymutil
     ln -s ${llvm}/bin/llvm-dwarfdump
@@ -74,14 +57,35 @@ stdenv.mkDerivation {
     ln -s ${unifdef}/bin/unifdef
     ln -s ${unifdef}/bin/unifdefall
 
-    ln -s ${bootstrap_cmds}/bin/mig
-
     ln -s ${gperf}/bin/gperf
     ln -s ${gcc}/bin/gcov
     ln -s ${gcc}/bin/mkdep
     ln -s ${indent}/bin/indent
-    ln -s ${binutils}/bin/lipo
     ln -s ${ctags}/bin/ctags
+  '' + stdenv.lib.optionalString stdenv.isDarwin ''
+    ln -s ${bootstrap_cmds}/bin/mig
+    ln -s ${binutils}/bin/lipo
+
+    ln -s ${cctools}/bin/ar
+    ln -s ${cctools}/bin/as
+    ln -s ${cctools}/bin/nm
+    ln -s ${cctools}/bin/nmedit
+    ln -s ${cctools}/bin/ld
+    ln -s ${cctools}/bin/libtool
+    ln -s ${cctools}/bin/strings
+    ln -s ${cctools}/bin/strip
+    ln -s ${cctools}/bin/install_name_tool
+    ln -s ${cctools}/bin/bitcode_strip
+    ln -s ${cctools}/bin/codesign_allocate
+    ln -s ${cctools}/bin/dsymutil
+    ln -s ${cctools}/bin/dyldinfo
+    ln -s ${cctools}/bin/otool
+    ln -s ${cctools}/bin/unwinddump
+    ln -s ${cctools}/bin/size
+    ln -s ${cctools}/bin/segedit
+    ln -s ${cctools}/bin/pagestuff
+    ln -s ${cctools}/bin/ranlib
+    ln -s ${cctools}/bin/redo_prebinding
   '';
 }
 
diff --git a/pkgs/development/tools/xcbuild/wrapper.nix b/pkgs/development/tools/xcbuild/wrapper.nix
index ef4ab245ec0c..2b01bdbb52b2 100644
--- a/pkgs/development/tools/xcbuild/wrapper.nix
+++ b/pkgs/development/tools/xcbuild/wrapper.nix
@@ -12,7 +12,7 @@ let
   };
 
   toolchain = callPackage ./toolchain.nix {
-    inherit cctools bootstrap_cmds toolchainName xcbuild binutils;
+    inherit cctools bootstrap_cmds toolchainName xcbuild binutils stdenv;
   };
 
   sdk = callPackage ./sdk.nix {
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 4f2a1d837952..2def672e6ad3 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -6435,6 +6435,7 @@ in
   xcbuild  = callPackage ../development/tools/xcbuild/wrapper.nix {
     inherit (darwin.apple_sdk.frameworks) CoreServices CoreGraphics ImageIO;
     inherit (darwin) cctools bootstrap_cmds binutils;
+    stdenv = clangStdenv;
   };
 
   xmlindent = callPackage ../development/web/xmlindent {};
