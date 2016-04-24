From: "bsmt" <bsmt@krax.in>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/10] add lldb.nix from 3.7
Date: Sun, 24 Apr 2016 22:52:49 +0000
Message-ID: <14962.patch.21f531e3851a@nixpkgs.nixlore.dev>
In-Reply-To: <14962@nixpkgs.nixlore.dev>
References: <14962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14962/commits/21f531e3851ac186d99ea619387a6fe6ef2e3b43
X-GitHub-Login: bsmt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/llvm/3.8/lldb.nix | 14 ++++++++++----
 1 file changed, 10 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/compilers/llvm/3.8/lldb.nix b/pkgs/development/compilers/llvm/3.8/lldb.nix
index 5a2dd0dbdb0e..187017ef42b6 100644
--- a/pkgs/development/compilers/llvm/3.8/lldb.nix
+++ b/pkgs/development/compilers/llvm/3.8/lldb.nix
@@ -7,7 +7,7 @@
 , which
 , libedit
 , llvm
-, clang
+, clang-unwrapped
 , python
 , version
 }:
@@ -25,11 +25,17 @@ stdenv.mkDerivation {
 
   buildInputs = [ cmake python which swig ncurses zlib libedit ];
 
+  preConfigure = ''
+    export CXXFLAGS="-pthread"
+    export LDFLAGS="-ldl"
+  '';
+
   cmakeFlags = [
     "-DCMAKE_BUILD_TYPE=Release"
-    "-DCMAKE_CXX_FLAGS=-std=c++11"
     "-DLLDB_PATH_TO_LLVM_BUILD=${llvm}"
-    "-DLLDB_PATH_TO_CLANG_BUILD=${clang}"
+    "-DLLDB_PATH_TO_CLANG_BUILD=${clang-unwrapped}"
+    "-DPYTHON_VERSION_MAJOR=2"
+    "-DPYTHON_VERSION_MINOR=7"
   ];
 
   enableParallelBuilding = true;
@@ -39,6 +45,6 @@ stdenv.mkDerivation {
     homepage    = http://llvm.org/;
     license     = stdenv.lib.licenses.bsd3;
     platforms   = stdenv.lib.platforms.all;
-    broken = true;
   };
 }
+
