From: "adisbladis" <adisbladis@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] shaderc: Turn buildInputs to nativeBuildInputs
Date: Sat, 19 Jan 2019 12:36:42 +0000
Message-ID: <54314.patch.731f0e06b130@nixpkgs.nixlore.dev>
In-Reply-To: <54314@nixpkgs.nixlore.dev>
References: <54314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54314/commits/731f0e06b130d4f037689b5e025c203539fb33c5
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These are all build-time only native dependencies
---
 pkgs/development/compilers/shaderc/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/shaderc/default.nix b/pkgs/development/compilers/shaderc/default.nix
index d56d939a0e05..c6826e8ccfe8 100644
--- a/pkgs/development/compilers/shaderc/default.nix
+++ b/pkgs/development/compilers/shaderc/default.nix
@@ -42,7 +42,7 @@ in stdenv.mkDerivation rec {
     ln -s ${spirv-headers} third_party/spirv-tools/external/spirv-headers
   '';
 
-  buildInputs = [ cmake python ];
+  nativeBuildInputs = [ cmake python ];
 
   postInstall = ''
     moveToOutput "lib/*.a" $static
@@ -50,6 +50,8 @@ in stdenv.mkDerivation rec {
 
   preConfigure = ''cmakeFlags="$cmakeFlags -DCMAKE_INSTALL_BINDIR=$bin/bin"'';
 
+  enableParallelBuilding = true;
+
   cmakeFlags = [ "-DSHADERC_SKIP_TESTS=ON" ];
 
   meta = with stdenv.lib; {
