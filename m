From: "Frederik Rietdijk" <fridh@fridh.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/9] netcdffortran: add hdf5 to passthru
Date: Tue, 25 Oct 2016 11:59:38 +0000
Message-ID: <19853.patch.6e06b2aeb724@nixpkgs.nixlore.dev>
In-Reply-To: <19853@nixpkgs.nixlore.dev>
References: <19853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19853/commits/6e06b2aeb7244d53cdd0b473e237c50a1ebb74ed
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/netcdf-fortran/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/libraries/netcdf-fortran/default.nix b/pkgs/development/libraries/netcdf-fortran/default.nix
index 35f675a305af..ea840b0867fc 100644
--- a/pkgs/development/libraries/netcdf-fortran/default.nix
+++ b/pkgs/development/libraries/netcdf-fortran/default.nix
@@ -11,6 +11,10 @@ stdenv.mkDerivation rec {
   buildInputs = [ netcdf hdf5 curl gfortran ];
   doCheck = true;
 
+  passthru = {
+    inherit hdf5;
+  };
+
   meta = with stdenv.lib; {
     description = "Fortran API to manipulate netcdf files";
     homepage = http://www.unidata.ucar.edu/software/netcdf/;
