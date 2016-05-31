From: "Ian-Woo Kim" <ianwookim@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cudnn: add cudatoolkit to propagatedBuildInputs
Date: Tue, 31 May 2016 20:15:11 +0000
Message-ID: <15878.patch.d84543f3807d@nixpkgs.nixlore.dev>
In-Reply-To: <15878@nixpkgs.nixlore.dev>
References: <15878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15878/commits/d84543f3807dddbe3fc5af439af53b852cce2725
X-GitHub-Login: wavewave
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/science/math/cudnn/default.nix           | 10 +++-------
 1 file changed, 3 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/libraries/science/math/cudnn/default.nix b/pkgs/development/libraries/science/math/cudnn/default.nix
index 80975c8dc7b3..87e9d929ed58 100644
--- a/pkgs/development/libraries/science/math/cudnn/default.nix
+++ b/pkgs/development/libraries/science/math/cudnn/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, requireFile }:
+{ stdenv, requireFile, cudatoolkit }:
 
 stdenv.mkDerivation rec {
   version = "4.0";
@@ -18,18 +18,14 @@ stdenv.mkDerivation rec {
 
   phases = "unpackPhase installPhase fixupPhase";
 
+  propagatedBuildInputs = [ cudatoolkit ];
+
   installPhase = ''
     mkdir -p $out
     cp -a include $out/include
     cp -a lib64 $out/lib64
   '';
 
-  # all binaries are already stripped
-  #dontStrip = true;
-
-  # we did this in prefixup already
-  #dontPatchELF = true;
-
   meta = {
     description = "NVIDIA CUDA Deep Neural Network library (cuDNN)";
     homepage = "https://developer.nvidia.com/cudnn";
