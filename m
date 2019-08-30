From: "Alexander Lebedev" <lebastr@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] colmap: fix pull request #67759
Date: Fri, 30 Aug 2019 12:01:12 +0000
Message-ID: <67759.patch.2250f8bd7169@nixpkgs.nixlore.dev>
In-Reply-To: <67759@nixpkgs.nixlore.dev>
References: <67759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67759/commits/2250f8bd7169de3117eee92ab1574c0917b0fdeb
X-GitHub-Login: lebastr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/science/misc/colmap/default.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/science/misc/colmap/default.nix b/pkgs/applications/science/misc/colmap/default.nix
index beeae9f5db15..3dc795826f9a 100644
--- a/pkgs/applications/science/misc/colmap/default.nix
+++ b/pkgs/applications/science/misc/colmap/default.nix
@@ -16,9 +16,10 @@ mkDerivation rec {
      sha256 = "1vnb62p0y2bnga173wmjs0lnyqdjikv0fkcxjzxm8187khk2lly8";
   };
   
-  buildInputs = [ boost_static ceres-solver eigen freeimage
-                  eigen freeimage glog libGLU glew qtbase ] ++
-		  lib.optional cudaSupport cudatoolkit;
+  buildInputs = [
+    boost_static ceres-solver eigen freeimage
+    eigen freeimage glog libGLU glew qtbase
+  ] ++ lib.optional cudaSupport cudatoolkit;
 
   nativeBuildInputs = [ cmake ];
 
