From: "chessai" <chessai1996@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] arrayfire: do not use cudatoolkit at all on darwin
Date: Sun, 20 Oct 2019 16:57:15 +0000
Message-ID: <71454.patch.3b8c8120c4c3@nixpkgs.nixlore.dev>
In-Reply-To: <71454@nixpkgs.nixlore.dev>
References: <71454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71454/commits/3b8c8120c4c3ec994b8664cf2abf5e9935aee3e8
X-GitHub-Login: chessai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/arrayfire/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/arrayfire/default.nix b/pkgs/development/libraries/arrayfire/default.nix
index 17f43a9ddfae..9fc6fc1f0515 100644
--- a/pkgs/development/libraries/arrayfire/default.nix
+++ b/pkgs/development/libraries/arrayfire/default.nix
@@ -7,6 +7,8 @@
 let
   version = "3.6.4";
 
+  cudaOnLinux = str: stdenv.lib.optionalString stdenv.isLinux str;
+
   clfftSource = fetchFromGitHub {
     owner = "arrayfire";
     repo = "clFFT";
@@ -41,7 +43,7 @@ in stdenv.mkDerivation {
     "-DAF_BUILD_OPENCL=OFF"
     "-DAF_BUILD_EXAMPLES=OFF"
     "-DBUILD_TESTING=OFF"
-    "-DCMAKE_LIBRARY_PATH=${cudatoolkit}/lib/stubs"
+    (cudaOnLinux "-DCMAKE_LIBRARY_PATH=${cudatoolkit}/lib/stubs")
   ];
 
   patches = [ ./no-download.patch ];
@@ -55,7 +57,7 @@ in stdenv.mkDerivation {
     cp -R --no-preserve=mode,ownership ${cl2hppSource} ./build/include/CL/cl2.hpp
   '';
 
-  preBuild = ''
+  preBuild = cudaOnLinux ''
     export CUDA_PATH="${cudatoolkit}"
   '';
 
