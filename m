From: "Bruno Bzeznik Bruno.Bzeznik@imag.fr" <Bruno.Bzeznik@imag.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nco: fixed the pkg name (version missing)
Date: Tue, 23 Feb 2016 14:16:46 +0000
Message-ID: <13389.patch.fb8c4fafb96c@nixpkgs.nixlore.dev>
In-Reply-To: <13389@nixpkgs.nixlore.dev>
References: <13389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13389/commits/fb8c4fafb96c4e5e78b148f0d9b4ecc33cf204d1
X-GitHub-Login: bzizou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also fixed too long description
---
 pkgs/development/libraries/nco/default.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/nco/default.nix b/pkgs/development/libraries/nco/default.nix
index 0a284722e029..f801e25d91fb 100644
--- a/pkgs/development/libraries/nco/default.nix
+++ b/pkgs/development/libraries/nco/default.nix
@@ -2,7 +2,7 @@
 
 stdenv.mkDerivation rec {
   version = "4.5.5";
-  name = "nco";
+  name = "nco-${version}";
 
   buildInputs = [ netcdf netcdfcxx4 gsl udunits antlr which curl ];
 
@@ -12,7 +12,8 @@ stdenv.mkDerivation rec {
   };
 
   meta = { 
-    description = "The NCO (netCDF Operator) toolkit manipulates and analyzes data stored in netCDF-accessible formats, including DAP, HDF4, and HDF5";
+    description = "NetCDF Operator toolkit";
+    longDescription = "The NCO (netCDF Operator) toolkit manipulates and analyzes data stored in netCDF-accessible formats, including DAP, HDF4, and HDF5";
     homepage = http://nco.sourceforge.net/;
     license = stdenv.lib.licenses.gpl3;
     maintainers = [ stdenv.lib.maintainers.bzizou ];
