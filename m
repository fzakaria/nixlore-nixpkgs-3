From: "Lancelot SIX" <lsix@lancelotsix.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] pkgs.hdf5: Fix mpi build
Date: Thu, 19 Nov 2015 14:41:29 +0000
Message-ID: <11153.patch.00270a79819e@nixpkgs.nixlore.dev>
In-Reply-To: <11153@nixpkgs.nixlore.dev>
References: <11153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11153/commits/00270a79819e798e1c7d3722fd7ac47a7ac1998c
X-GitHub-Login: lsix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/hdf5/default.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/misc/hdf5/default.nix b/pkgs/tools/misc/hdf5/default.nix
index 8c32f95b0149..9a7ae948da13 100644
--- a/pkgs/tools/misc/hdf5/default.nix
+++ b/pkgs/tools/misc/hdf5/default.nix
@@ -8,7 +8,11 @@
 , enableShared ? true
 }:
 
-with { inherit (stdenv.lib) optional; };
+# cpp and mpi opitons are mutually exclusive
+# (--enable-unsupported could be used to force the build)
+assert !cpp || mpi != null;
+
+with { inherit (stdenv.lib) optional optionals; };
 
 stdenv.mkDerivation rec {
   version = "1.8.16";
@@ -35,7 +39,7 @@ stdenv.mkDerivation rec {
     ++ optional cpp "--enable-cxx"
     ++ optional (gfortran != null) "--enable-fortran"
     ++ optional (szip != null) "--with-szlib=${szip}"
-    ++ optional (mpi != null) "--enable-parallel"
+    ++ optionals (mpi != null) ["--enable-parallel" "CC=${mpi}/bin/mpicc"]
     ++ optional enableShared "--enable-shared";
 
   patches = [./bin-mv.patch];
