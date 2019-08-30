From: "Alexander Lebedev" <lebastr@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] colmap: fix pull request #67759
Date: Fri, 30 Aug 2019 12:01:13 +0000
Message-ID: <67759.patch.f33a122a18f9@nixpkgs.nixlore.dev>
In-Reply-To: <67759@nixpkgs.nixlore.dev>
References: <67759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67759/commits/f33a122a18f9afce8d2f0596e446bf6e2144b3af
X-GitHub-Login: lebastr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/science/misc/colmap/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/science/misc/colmap/default.nix b/pkgs/applications/science/misc/colmap/default.nix
index 3dc795826f9a..672569ed1002 100644
--- a/pkgs/applications/science/misc/colmap/default.nix
+++ b/pkgs/applications/science/misc/colmap/default.nix
@@ -17,8 +17,8 @@ mkDerivation rec {
   };
   
   buildInputs = [
-    boost_static ceres-solver eigen freeimage
-    eigen freeimage glog libGLU glew qtbase
+    boost_static ceres-solver eigen
+    freeimage glog libGLU glew qtbase
   ] ++ lib.optional cudaSupport cudatoolkit;
 
   nativeBuildInputs = [ cmake ];
