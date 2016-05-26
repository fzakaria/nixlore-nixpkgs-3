From: "Bruno Bzeznik Bruno.Bzeznik@imag.fr" <Bruno.Bzeznik@imag.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] netcdf: added parallel i/o support
Date: Thu, 26 May 2016 13:29:37 +0000
Message-ID: <15721.patch.ae24f149dc39@nixpkgs.nixlore.dev>
In-Reply-To: <15721@nixpkgs.nixlore.dev>
References: <15721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15721/commits/ae24f149dc3914332fd1a5097d34fe8ac4dc668b
X-GitHub-Login: bzizou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/netcdf/default.nix | 13 +++++++++----
 pkgs/top-level/all-packages.nix               |  2 ++
 2 files changed, 11 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/libraries/netcdf/default.nix b/pkgs/development/libraries/netcdf/default.nix
index 9659ae5273de..0b14d65c7f7a 100644
--- a/pkgs/development/libraries/netcdf/default.nix
+++ b/pkgs/development/libraries/netcdf/default.nix
@@ -1,6 +1,8 @@
 { stdenv, fetchurl,
   zlib, hdf5, m4,
-  curl # for DAP
+  curl, # for DAP
+  mpiEnabled ? false,
+  openmpi, hdf5-mpi # For parallel I/O
 }:
     
 stdenv.mkDerivation rec {
@@ -11,12 +13,15 @@ stdenv.mkDerivation rec {
     };
 
     buildInputs = [
-        zlib hdf5 m4 curl
-    ];
+        ( if mpiEnabled == true then hdf5-mpi else hdf5 )
+        zlib m4 curl
+    ]
+    ++ (stdenv.lib.optionals mpiEnabled [ openmpi ]);
 
     configureFlags = [
         "--enable-netcdf-4"
         "--enable-dap"
         "--enable-shared"
-    ];
+    ]
+    ++ (stdenv.lib.optionals mpiEnabled [ "--enable-parallel-tests" ]);
 }
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index df56303c7742..e1eb341ec690 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2423,6 +2423,8 @@ let
   netatalk = callPackage ../tools/filesystems/netatalk { };
 
   netcdf = callPackage ../development/libraries/netcdf { };
+ 
+  netcdf-mpi = callPackage ../development/libraries/netcdf { mpiEnabled = true; };
 
   netcdfcxx4 = callPackage ../development/libraries/netcdf-cxx4 { };
 
