From: "David McFarland" <corngood@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/15] add libtool dependency to shaderc
Date: Sun, 25 Sep 2016 00:35:25 +0000
Message-ID: <18940.patch.021228a98bb8@nixpkgs.nixlore.dev>
In-Reply-To: <18940@nixpkgs.nixlore.dev>
References: <18940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18940/commits/021228a98bb81281b0dfe31cf7686680ae62b25c
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/shaderc/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/compilers/shaderc/default.nix b/pkgs/development/compilers/shaderc/default.nix
index df0c136d05f5..84ab495fb531 100644
--- a/pkgs/development/compilers/shaderc/default.nix
+++ b/pkgs/development/compilers/shaderc/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, fetchFromGitHub, cmake, glslang, spirv-tools, python }:
+{ stdenv, fetchFromGitHub, cmake, glslang, spirv-tools, python, libtool }:
 
 stdenv.mkDerivation rec {
   name = "shaderc-git-${version}";
@@ -19,7 +19,7 @@ stdenv.mkDerivation rec {
     ln -s ${spirv-tools.headers} third_party/spirv-tools/external/spirv-headers
   '';
 
-  buildInputs = [ cmake glslang python ];
+  buildInputs = [ cmake glslang python libtool ];
   enableParallelBuilding = true;
 
   cmakeFlags = [ "-DSHADERC_SKIP_TESTS=ON" "-DSHADERC_GLSLANG_DIR=${glslang.src}" ];
