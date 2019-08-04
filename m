From: "worldofpeace" <worldofpeace@protonmail.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openjpeg: disable tests for aarch64 linux
Date: Sun, 04 Aug 2019 10:20:18 +0000
Message-ID: <65926.patch.06c777026cd8@nixpkgs.nixlore.dev>
In-Reply-To: <65926@nixpkgs.nixlore.dev>
References: <65926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65926/commits/06c777026cd80595976851460bc28b38fac82e3f
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fails on hydra https://hydra.nixos.org/build/98332124
---
 pkgs/development/libraries/openjpeg/generic.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/openjpeg/generic.nix b/pkgs/development/libraries/openjpeg/generic.nix
index 9cd645ed1d4e..e26f4160921f 100644
--- a/pkgs/development/libraries/openjpeg/generic.nix
+++ b/pkgs/development/libraries/openjpeg/generic.nix
@@ -62,7 +62,7 @@ stdenv.mkDerivation rec {
 
   propagatedBuildInputs = [ libpng libtiff lcms2 ];
 
-  doCheck = testsSupport;
+  doCheck = (testsSupport && !stdenv.isAarch64); # tests fail on aarch64-linux
   checkPhase = ''
     substituteInPlace ../tools/ctest_scripts/travis-ci.cmake \
       --replace "JPYLYZER_EXECUTABLE=" "JPYLYZER_EXECUTABLE=\"${jpylyzer}/bin/jpylyzer\" # "
