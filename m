From: "Joachim Breitner" <mail@joachim-breitner.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Work around for #56156
Date: Sun, 24 Feb 2019 01:50:16 +0000
Message-ID: <56272.patch.aa33e876ba77@nixpkgs.nixlore.dev>
In-Reply-To: <56272@nixpkgs.nixlore.dev>
References: <56272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56272/commits/aa33e876ba7740ae67ad1a44e977c1a59beea264
X-GitHub-Login: nomeata
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/llvm/6/llvm.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/compilers/llvm/6/llvm.nix b/pkgs/development/compilers/llvm/6/llvm.nix
index f16f3f721379..cd250d020058 100644
--- a/pkgs/development/compilers/llvm/6/llvm.nix
+++ b/pkgs/development/compilers/llvm/6/llvm.nix
@@ -79,6 +79,9 @@ in stdenv.mkDerivation (rec {
     substituteInPlace unittests/Support/CMakeLists.txt \
       --replace "add_subdirectory(DynamicLibrary)" ""
     rm unittests/Support/DynamicLibrary/DynamicLibraryTest.cpp
+  '' + optionalString stdenv.targetPlatform.isAndroid ''
+    echo "Deleting test case that fails when host platform contains \"and\""
+    rm ./test/CodeGen/AMDGPU/llvm.amdgcn.mbcnt.ll
   '';
 
   # hacky fix: created binaries need to be run before installation
