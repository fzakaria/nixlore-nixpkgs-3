From: "nomeata" <nomeata@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot build LLVM-6 for Android
Date: Sun, 24 Feb 2019 00:35:29 +0000
Message-ID: <56156.c466718543@nixpkgs.nixlore.dev>
In-Reply-To: <56156@nixpkgs.nixlore.dev>
References: <56156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/56156#issuecomment-466718543
X-GitHub-Login: nomeata
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This might be a work-around:
```diff
diff --git a/pkgs/development/compilers/llvm/6/llvm.nix b/pkgs/development/compilers/llvm/6/llvm.nix
index f16f3f72137..cd250d02005 100644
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
```
