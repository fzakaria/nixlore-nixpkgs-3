From: "Vlad Ki" <vlad@kirillov.im>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ceres-solver: glog builds on darwin just fine now
Date: Sat, 19 Nov 2016 12:50:45 +0000
Message-ID: <20549.patch.01643264c22f@nixpkgs.nixlore.dev>
In-Reply-To: <20549@nixpkgs.nixlore.dev>
References: <20549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20549/commits/01643264c22f718e53adf94cbc84ba8424bd89f3
X-GitHub-Login: proger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/ceres-solver/default.nix | 11 ++---------
 1 file changed, 2 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/libraries/ceres-solver/default.nix b/pkgs/development/libraries/ceres-solver/default.nix
index 24d309372047..7cd848e602aa 100644
--- a/pkgs/development/libraries/ceres-solver/default.nix
+++ b/pkgs/development/libraries/ceres-solver/default.nix
@@ -3,7 +3,7 @@
 , fetchurl
 , cmake
 , google-gflags ? null
-, glog ? null
+, glog
 , runTests ? false
 }:
 
@@ -12,11 +12,6 @@ assert runTests -> google-gflags != null;
 
 let
   version = "1.10.0";
-
-  # glog currently doesn't build on darwin
-  # Issue: https://code.google.com/p/google-glog/issues/detail?id=121
-  useGlog = glog != null && !stdenv.isDarwin;
-
 in
 stdenv.mkDerivation {
   name = "ceres-solver-${version}";
@@ -26,8 +21,7 @@ stdenv.mkDerivation {
     sha256 = "20bb5db05c3e3e14a4062e2cf2b0742d2653359549ecded3e0653104ef3deb17";
   };
 
-  buildInputs = [ cmake ]
-    ++ stdenv.lib.optional useGlog glog
+  buildInputs = [ cmake glog ]
     ++ stdenv.lib.optional (google-gflags != null) google-gflags;
 
   inherit eigen;
@@ -38,7 +32,6 @@ stdenv.mkDerivation {
 
   cmakeFlags = "
     -DEIGEN_INCLUDE_DIR=${eigen}/include/eigen3
-    ${if !useGlog then "-DMINIGLOG=ON" else ""}
   ";
 
   meta = with stdenv.lib; {
