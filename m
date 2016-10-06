From: "dipinhora" <dipin@sendence.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/9] llvm 3.7: Fix libLTO compatibility_version for 3.7.
Date: Thu, 06 Oct 2016 22:15:00 +0000
Message-ID: <19312.patch.28c680620234@nixpkgs.nixlore.dev>
In-Reply-To: <19312@nixpkgs.nixlore.dev>
References: <19312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19312/commits/28c68062023491e0ad06c899345f6fe9b3e39fee
X-GitHub-Login: dipinhora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/llvm/3.7/llvm.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/compilers/llvm/3.7/llvm.nix b/pkgs/development/compilers/llvm/3.7/llvm.nix
index cc65c69927c5..b06b149e97c1 100644
--- a/pkgs/development/compilers/llvm/3.7/llvm.nix
+++ b/pkgs/development/compilers/llvm/3.7/llvm.nix
@@ -28,6 +28,7 @@ in stdenv.mkDerivation rec {
     sourceRoot=$PWD/llvm
     unpackFile ${compiler-rt_src}
     mv compiler-rt-* $sourceRoot/projects/compiler-rt
+    sed -i 's/-compatibility_version .* -current_version/-compatibility_version 1 -current_version/g' $sourceRoot/tools/llvm-shlib/CMakeLists.txt
   '';
 
   buildInputs = [ perl groff cmake libxml2 python libffi ]
@@ -37,6 +38,7 @@ in stdenv.mkDerivation rec {
 
   # hacky fix: created binaries need to be run before installation
   preBuild = ''
+    sed -i 's/-compatibility_version .* -current_version/-compatibility_version 1 -current_version/g' $PWD/tools/lto/CMakeFiles/LTO.dir/link.txt
     mkdir -p $out/
     ln -sv $PWD/lib $out
   '';
