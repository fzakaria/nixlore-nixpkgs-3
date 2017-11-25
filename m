From: "danbst" <abcz2.uprola@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] WIP: fix remaining evaluation errors
Date: Sat, 25 Nov 2017 06:55:17 +0000
Message-ID: <32019.patch.96122c3cd3a9@nixpkgs.nixlore.dev>
In-Reply-To: <32019@nixpkgs.nixlore.dev>
References: <32019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32019/commits/96122c3cd3a9ccbefa7b7a4bfde3f15a6f0b9738
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/h5py/default.nix | 2 +-
 pkgs/top-level/all-packages.nix                  | 4 ++--
 2 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/h5py/default.nix b/pkgs/development/python-modules/h5py/default.nix
index 29710df8842f..a541d963d141 100644
--- a/pkgs/development/python-modules/h5py/default.nix
+++ b/pkgs/development/python-modules/h5py/default.nix
@@ -7,7 +7,7 @@ with stdenv.lib;
 let
   asserts =
     assert hdf5.mpiSupport -> mpi4py != null && hdf5.mpi == mpi4py.mpi;
-    []
+    [];
 
   mpi = hdf5.mpi;
   mpiSupport = hdf5.mpiSupport;
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 849e623ce7c1..d293a1c71fcf 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -5577,7 +5577,7 @@ with pkgs;
       else if targetPlatform.libc == "libSystem" then darwin.xcode
       else null;
     in wrapCCWith {
-      name = assert targetPlatform != buildPlatform; "gcc-cross-wrapper";
+      name = "gcc-cross-wrapper";
       cc = gccFun {
         # copy-pasted
         inherit noSysDirs;
@@ -5596,7 +5596,7 @@ with pkgs;
 
   # Only needed for mingw builds
   gccCrossMingw2 = wrapCCWith {
-    name = assert targetPlatform != buildPlatform; "gcc-cross-wrapper";
+    name = "gcc-cross-wrapper";
     cc = gccCrossStageStatic.gcc or gcc;
     libc = windows.mingw_headers2;
   };
