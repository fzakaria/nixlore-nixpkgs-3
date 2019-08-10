From: "Szczepan Zalega" <szszszsz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] glm: 0.9.8.5 -> 0.9.9.5
Date: Sat, 10 Aug 2019 10:40:35 +0000
Message-ID: <66430.patch.962dfaaf1701@nixpkgs.nixlore.dev>
In-Reply-To: <66430@nixpkgs.nixlore.dev>
References: <66430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66430/commits/962dfaaf170114e89ad880b1dea4bd1660e2dd95
X-GitHub-Login: szszszsz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Remove GCC7 platfrom patch, ported from newer glm
384dab02e45a8ad3c1a3fa0906e0d5682c5b27b9 is already a part of 0.9.9.5 release, and available from 0.9.9.0

Builds; not tested in action
---
 pkgs/development/libraries/glm/default.nix | 9 ++-------
 1 file changed, 2 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/libraries/glm/default.nix b/pkgs/development/libraries/glm/default.nix
index 319a0359c581..29507d131159 100644
--- a/pkgs/development/libraries/glm/default.nix
+++ b/pkgs/development/libraries/glm/default.nix
@@ -1,12 +1,12 @@
 { stdenv, fetchurl, fetchzip, cmake }:
 
 stdenv.mkDerivation rec {
-  version = "0.9.8.5";
+  version = "0.9.9.5";
   name = "glm-${version}";
 
   src = fetchzip {
     url = "https://github.com/g-truc/glm/releases/download/${version}/${name}.zip";
-    sha256 = "0dkfj4hin3am9fxgcvwr5gj0h9y52x7wa03lfwb3q0bvaj1rsly2";
+    sha256 = "1rn875y5fqqr350w05bbvd5cbhzq90nbqlv1bcrm9664pih2glm5";
   };
 
   nativeBuildInputs = [ cmake ];
@@ -16,15 +16,10 @@ stdenv.mkDerivation rec {
   cmakeConfigureFlags = [ "-DGLM_INSTALL_ENABLE=off" ];
 
   # fetch newer version of platform.h which correctly supports gcc 7.3
-  gcc7PlatformPatch = fetchurl {
-    url = "https://raw.githubusercontent.com/g-truc/glm/384dab02e45a8ad3c1a3fa0906e0d5682c5b27b9/glm/simd/platform.h";
-    sha256 = "0ym0sgwznxhfyi014xs55x3ql7r65fjs34sqb5jiaffkdhkqgzia";
-  };
 
   postPatch = ''
     substituteInPlace CMakeLists.txt \
       --replace '"''${CMAKE_CURRENT_BINARY_DIR}/''${GLM_INSTALL_CONFIGDIR}' '"''${GLM_INSTALL_CONFIGDIR}'
-    cp ${gcc7PlatformPatch} glm/simd/platform.h
   '';
 
   NIX_CFLAGS_COMPILE = stdenv.lib.optionals stdenv.isDarwin [
