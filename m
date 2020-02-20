From: =?utf-8?q?Lengyel_Bal=C3=A1zs?= <ikervagyok@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] LAMMPS: fix building without MPI
Date: Thu, 20 Feb 2020 08:53:29 +0000
Message-ID: <80614.patch.37d168e90993@nixpkgs.nixlore.dev>
In-Reply-To: <80614@nixpkgs.nixlore.dev>
References: <80614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80614/commits/37d168e909931e633be5d436ec0cbe68b6171b70
X-GitHub-Login: ikervagyok
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../science/molecular-dynamics/lammps/default.nix        | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/science/molecular-dynamics/lammps/default.nix b/pkgs/applications/science/molecular-dynamics/lammps/default.nix
index 6baaf30e08a0..8aba23a8ebb1 100644
--- a/pkgs/applications/science/molecular-dynamics/lammps/default.nix
+++ b/pkgs/applications/science/molecular-dynamics/lammps/default.nix
@@ -4,13 +4,16 @@
 , mpi ? null
 }:
 let
+  withMPI = (mpi != null);
+
   packages = [
     "asphere" "body" "class2" "colloid" "compress" "coreshell" "dipole"
-    "granular" "kspace" "manybody" "mc" "meam" "misc" "molecule" "mpiio" "opt"
+    "granular" "kspace" "manybody" "mc" "meam" "misc" "molecule" "opt"
     "peri" "poems" "qeq" "replica" "rigid" "shock" "snap" "srd" "user-atc"
     "user-fep" "user-manifold" "user-misc" "user-molfile" "user-reaxc"
     "kokkos" "python"
-  ];
+  ]
+  ++ stdenv.lib.optionals withMPI [ "mpiio" ];
 
   lammps_includes = [
     "-DLAMMPS_EXCEPTIONS=yes"
@@ -19,8 +22,6 @@ let
     "-DBUILD_LIB=yes"
   ];
 
-  withMPI = (mpi != null);
-
 in
 stdenv.mkDerivation rec {
   # LAMMPS has weird versioning converted to ISO 8601 format
