From: "bsmt" <bsmt@krax.in>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/10] mark lld and lldb as broken
Date: Sun, 24 Apr 2016 22:52:47 +0000
Message-ID: <14962.patch.4409b3571633@nixpkgs.nixlore.dev>
In-Reply-To: <14962@nixpkgs.nixlore.dev>
References: <14962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14962/commits/4409b35716335e9888a71cb67e6ebbd3255e7758
X-GitHub-Login: bsmt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../compilers/llvm/3.8/default.nix            |  5 ++-
 pkgs/development/compilers/llvm/3.8/lld.nix   | 31 +++++++++++++++++++
 pkgs/development/compilers/llvm/3.8/lldb.nix  | 15 +++------
 3 files changed, 38 insertions(+), 13 deletions(-)
 create mode 100644 pkgs/development/compilers/llvm/3.8/lld.nix

diff --git a/pkgs/development/compilers/llvm/3.8/default.nix b/pkgs/development/compilers/llvm/3.8/default.nix
index 74bac45bf6c8..2ffafd218441 100644
--- a/pkgs/development/compilers/llvm/3.8/default.nix
+++ b/pkgs/development/compilers/llvm/3.8/default.nix
@@ -33,10 +33,9 @@ let
       inherit clang-tools-extra_src stdenv;
     };
 
-    # lld doesn't build yet
-    #lld = callPackage ./lld.nix { };
+    lld = callPackage ./lld.nix { };
 
-    #lldb = callPackage ./lldb.nix { };
+    lldb = callPackage ./lldb.nix { };
 
     # libc++ and libc++abi aren't actually used for anything currently.
     # they're only really necessary on OS X, and even then only when testing compiler-rt
diff --git a/pkgs/development/compilers/llvm/3.8/lld.nix b/pkgs/development/compilers/llvm/3.8/lld.nix
new file mode 100644
index 000000000000..7bb31ddee5d9
--- /dev/null
+++ b/pkgs/development/compilers/llvm/3.8/lld.nix
@@ -0,0 +1,31 @@
+{ stdenv, fetch, cmake, llvm, ncurses, zlib, python, version }:
+
+stdenv.mkDerivation {
+  name = "lld-${version}";
+
+  src = fetch "lld" "94704dda228c9f75f4403051085001440b458501ec97192eee06e8e67f7f9f0c";
+
+  preUnpack = ''
+    unpackFile ${llvm.src}
+    export cmakeFlags="$cmakeFlags -DLLD_PATH_TO_LLVM_SOURCE="`ls -d $PWD/llvm-*`
+  '';
+
+  buildInputs = [ cmake ncurses zlib python ];
+
+  cmakeFlags = [
+    "-DLLD_VERSION=${version}"
+    "-DCMAKE_BUILD_TYPE=Release"
+    "-DCMAKE_CXX_FLAGS=-std=c++11"
+    "-DLLD_PATH_TO_LLVM_BUILD=${llvm}"
+  ];
+
+  enableParallelBuilding = true;
+
+  meta = {
+    description = "A set of modular code for creating linker tools";
+    homepage    = http://llvm.org/;
+    license     = stdenv.lib.licenses.bsd3;
+    platforms   = stdenv.lib.platforms.all;
+    broken      = true;
+  };
+}
diff --git a/pkgs/development/compilers/llvm/3.8/lldb.nix b/pkgs/development/compilers/llvm/3.8/lldb.nix
index fe69130e71a7..5a2dd0dbdb0e 100644
--- a/pkgs/development/compilers/llvm/3.8/lldb.nix
+++ b/pkgs/development/compilers/llvm/3.8/lldb.nix
@@ -7,7 +7,7 @@
 , which
 , libedit
 , llvm
-, clang-unwrapped
+, clang
 , python
 , version
 }:
@@ -15,7 +15,7 @@
 stdenv.mkDerivation {
   name = "lldb-${version}";
 
-  src = fetch "lldb" "008fdbyza13ym3v0xpans4z4azw4y16hcbgrrnc4rx2mxwaw62ws";
+  src = fetch "lldb" "e3f68f44147df0433e7989bf6ed1c58ff28d7c68b9c47553cb9915f744785a35";
 
   patchPhase = ''
     sed -i 's|/usr/bin/env||' \
@@ -25,17 +25,11 @@ stdenv.mkDerivation {
 
   buildInputs = [ cmake python which swig ncurses zlib libedit ];
 
-  preConfigure = ''
-    export CXXFLAGS="-pthread"
-    export LDFLAGS="-ldl"
-  '';
-
   cmakeFlags = [
     "-DCMAKE_BUILD_TYPE=Release"
+    "-DCMAKE_CXX_FLAGS=-std=c++11"
     "-DLLDB_PATH_TO_LLVM_BUILD=${llvm}"
-    "-DLLDB_PATH_TO_CLANG_BUILD=${clang-unwrapped}"
-    "-DPYTHON_VERSION_MAJOR=2"
-    "-DPYTHON_VERSION_MINOR=7"
+    "-DLLDB_PATH_TO_CLANG_BUILD=${clang}"
   ];
 
   enableParallelBuilding = true;
@@ -45,5 +39,6 @@ stdenv.mkDerivation {
     homepage    = http://llvm.org/;
     license     = stdenv.lib.licenses.bsd3;
     platforms   = stdenv.lib.platforms.all;
+    broken = true;
   };
 }
