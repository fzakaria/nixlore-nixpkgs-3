From: "Laure Tavard" <laure.tavard@univ-grenoble-alpes.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] cdo: init at 1.7.2
Date: Mon, 06 Feb 2017 15:02:38 +0000
Message-ID: <22496.patch.ddf1a2ffbf70@nixpkgs.nixlore.dev>
In-Reply-To: <22496@nixpkgs.nixlore.dev>
References: <22496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22496/commits/ddf1a2ffbf7066796dcdf204f6b04c5b894fba68
X-GitHub-Login: ltavard
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/maintainers.nix                        |  1 +
 pkgs/development/libraries/cdo/default.nix | 52 ++++++----------------
 pkgs/top-level/all-packages.nix            |  2 +-
 3 files changed, 15 insertions(+), 40 deletions(-)

diff --git a/lib/maintainers.nix b/lib/maintainers.nix
index 8a3584b0b8d0..c58a83a862ff 100644
--- a/lib/maintainers.nix
+++ b/lib/maintainers.nix
@@ -442,6 +442,7 @@
   tailhook = "Paul Colomiets <paul@colomiets.name>";
   taktoa = "Remy Goldschmidt <taktoa@gmail.com>";
   tavyc = "Octavian Cerna <octavian.cerna@gmail.com>";
+  ltavard = "Laure Tavard <laure.tavard@univ-grenoble-alpes.fr>";
   teh = "Tom Hunger <tehunger@gmail.com>";
   telotortium = "Robert Irelan <rirelan@gmail.com>";
   thall = "Niclas Thall <niclas.thall@gmail.com>";
diff --git a/pkgs/development/libraries/cdo/default.nix b/pkgs/development/libraries/cdo/default.nix
index 6168d2d198b5..3449c0272616 100644
--- a/pkgs/development/libraries/cdo/default.nix
+++ b/pkgs/development/libraries/cdo/default.nix
@@ -1,60 +1,34 @@
-{ stdenv, fetchurl, curl
-, enable_data ? true        # DATA support [default=yes]
-, enable_grib ? true        # GRIB support [default=yes]
-, enable_cgribex ? true     # Use the CGRIBEX library [default=yes]
-, enable_service ? true     # Use the service library [default=yes]
-, enable_extra ? true       # Use the extra library [default=yes]
-, enable_ieg ? true         # Use the ieg library [default=yes]
+{ stdenv, fetchurl, curl, hdf5, netcdf
 , enable_cdi_lib ? false    # build, install and link to a CDI library [default=no]
 , enable_all_static ? false # build a completely statically linked CDO binary  [default=no]
 , enable_cxx ? false        # Use CXX as default compiler [default=no]
-, with_gnu_ld ? false       # assume the C compiler uses GNU ld [default=no]
-, with_hdf5 ? true          #<yes|no|directory> (default=no) location of HDF5 library
-, hdf5 ? null
-, with_netcdf ? true        #<yes|no|directory> (default=no)location of NetCDF library
-, netcdf ? null 
 }:
 
-assert with_netcdf   -> ( netcdf != null );
-assert with_hdf5     -> ( hdf5 != null );
-
 stdenv.mkDerivation rec {
   version = "1.7.2";
   name = "cdo-${version}";
   
   # Dependencies 
-  buildInputs = [ curl ]
-    ++ stdenv.lib.optional with_netcdf [ netcdf ]
-    ++ stdenv.lib.optional with_hdf5 [ hdf5 ];
+  buildInputs = [ curl netcdf hdf5 ];
 
   src = fetchurl {
     url = "https://code.zmaw.de/attachments/download/12760/${name}.tar.gz";
     sha256 = "4c43eba7a95f77457bfe0d30fb82382b3b5f2b0cf90aca6f0f0a008f6cc7e697";
   };
 
-  # Check phase
-  doCheck = true;
- 
-  # Configure phase 
-  configureFlags = ''
-    ${if enable_data then       "--enable-data" else ""}
-    ${if enable_grib then       "--enable-grib" else ""}
-    ${if enable_cgribex then    "--enable-cgribex" else ""}
-    ${if enable_service then    "--enable-service" else ""}
-    ${if enable_extra then      "--enable-extra" else ""}
-    ${if enable_ieg then        "--enable-ieg" else ""}
-    ${if enable_cdi_lib then    "--enable-cdi-lib" else ""}
-    ${if enable_all_static then "--enable-all-static" else ""}
-    ${if enable_cxx then        "--enable-cxx" else ""}
-    ${if with_gnu_ld then       "--with-gnu-ld" else ""}
-    ${if with_hdf5 then         "--with-hdf5=${hdf5}" else "--with-hdf5=no"}
-    ${if with_netcdf then       "--with-netcdf=${netcdf}" else "--with-netcdf=no"}
-    '';
+ # Configure phase 
+ configureFlags = [
+   "--with-netcdf=${netcdf}" "--with-hdf5=${hdf5}"]
+   ++ stdenv.lib.optional (enable_cdi_lib) "--enable-cdi-lib"
+   ++ stdenv.lib.optional (enable_all_static) "--enable-all-static"
+   ++ stdenv.lib.optional (enable_cxx) "--enable-cxx";
 
   meta = {
-    description = "collection of command line Operators to manipulate and analyse Climate and NWP model Data";
-    longDescription = '' Supported data formats are GRIB 1/2, netCDF 3/4, SERVICE, EXTRA and IEG. 
-    There are more than 600 operators available. '';
+    description = "Collection of command line Operators to manipulate and analyse Climate and NWP model Data";
+    longDescription = ''
+      Supported data formats are GRIB 1/2, netCDF 3/4, SERVICE, EXTRA and IEG.
+      There are more than 600 operators available.
+    '';
     homepage = https://code.zmaw.de/projects/cdo/;
     license = stdenv.lib.licenses.gpl2;
     maintainers = [ stdenv.lib.maintainers.ltavard ];
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 8a0bf6dee6b4..3b66fc4f1f38 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -6729,7 +6729,7 @@ in
 
   cdk = callPackage ../development/libraries/cdk {};
 
-  cdo = callPackage ../development/libraries/cdo { };
+  cdo = callPackage ../development/libraries/cdo {};
 
   cimg = callPackage  ../development/libraries/cimg { };
 
