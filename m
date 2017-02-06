From: "zimbatm" <zimbatm@zimbatm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] cdo: add darwin as a valid platform
Date: Mon, 06 Feb 2017 15:02:39 +0000
Message-ID: <22496.patch.cc916873af4a@nixpkgs.nixlore.dev>
In-Reply-To: <22496@nixpkgs.nixlore.dev>
References: <22496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22496/commits/cc916873af4a6cd31cb91d2967a174b71bb246f9
X-GitHub-Login: ltavard
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/cdo/default.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/libraries/cdo/default.nix b/pkgs/development/libraries/cdo/default.nix
index 3449c0272616..b7768a3d2455 100644
--- a/pkgs/development/libraries/cdo/default.nix
+++ b/pkgs/development/libraries/cdo/default.nix
@@ -7,8 +7,8 @@
 stdenv.mkDerivation rec {
   version = "1.7.2";
   name = "cdo-${version}";
-  
-  # Dependencies 
+
+  # Dependencies
   buildInputs = [ curl netcdf hdf5 ];
 
   src = fetchurl {
@@ -16,7 +16,7 @@ stdenv.mkDerivation rec {
     sha256 = "4c43eba7a95f77457bfe0d30fb82382b3b5f2b0cf90aca6f0f0a008f6cc7e697";
   };
 
- # Configure phase 
+ # Configure phase
  configureFlags = [
    "--with-netcdf=${netcdf}" "--with-hdf5=${hdf5}"]
    ++ stdenv.lib.optional (enable_cdi_lib) "--enable-cdi-lib"
@@ -32,6 +32,6 @@ stdenv.mkDerivation rec {
     homepage = https://code.zmaw.de/projects/cdo/;
     license = stdenv.lib.licenses.gpl2;
     maintainers = [ stdenv.lib.maintainers.ltavard ];
-    platforms = stdenv.lib.platforms.linux;
-    };
+    platforms = with stdenv.lib.platforms; linux ++ darwin;
+  };
 }
