From: =?utf-8?q?Markus_M=C3=BCller?= <markus.mueller.1.g@googlemail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/14] netcdffortran-mpi: new override
Date: Fri, 23 Aug 2019 12:23:25 +0000
Message-ID: <67338.patch.6e750410054c@nixpkgs.nixlore.dev>
In-Reply-To: <67338@nixpkgs.nixlore.dev>
References: <67338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67338/commits/6e750410054c24a6cc8afc0d42900e202678e653
X-GitHub-Login: mamueller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is just a suggested override of netcdffortran wiht hdf5-mpi and netcdf-mpi as inputs.
The resulting fortran library can then be used for parallel IO.
Since I am new to nix it helped me a lot to find the netcdf-mpi package
directly before I was aware of the fact that it actually uses the same
function as netcdf just with the parallel version of hdf5. I therefore
suggest the same for the fortran binding.
---
 pkgs/top-level/all-packages.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 6d3741cae398..b9c7c7b00f68 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -5381,6 +5381,11 @@ in
   netcdfcxx4 = callPackage ../development/libraries/netcdf-cxx4 { };
 
   netcdffortran = callPackage ../development/libraries/netcdf-fortran { };
+  
+  netcdffortran-mpi = appendToName "mpi" (netcdffortran.override {
+    hdf5 = hdf5-mpi;
+    netcdf= netcdf-mpi;
+  });
 
   nco = callPackage ../development/libraries/nco { };
 
