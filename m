From: "Will Dietz" <w@wdtz.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] netcdf: 4.6.1 -> 4.6.3
Date: Mon, 04 Mar 2019 16:09:23 +0000
Message-ID: <56830.patch.66dbb47f415e@nixpkgs.nixlore.dev>
In-Reply-To: <56830@nixpkgs.nixlore.dev>
References: <56830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56830/commits/66dbb47f415eb8816f58c65449a85255559e4ddb
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/Unidata/netcdf-c/releases/tag/v4.6.2
https://github.com/Unidata/netcdf-c/releases/tag/v4.6.3
---
 pkgs/development/libraries/netcdf/default.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/libraries/netcdf/default.nix b/pkgs/development/libraries/netcdf/default.nix
index 0c597fc4b335..3aa9ca4cb739 100644
--- a/pkgs/development/libraries/netcdf/default.nix
+++ b/pkgs/development/libraries/netcdf/default.nix
@@ -9,11 +9,12 @@ let
   mpiSupport = hdf5.mpiSupport;
   mpi = hdf5.mpi;
 in stdenv.mkDerivation rec {
-  name = "netcdf-4.6.1";
+  pname = "netcdf";
+  version = "4.6.3";
 
   src = fetchurl {
-    url = "https://www.unidata.ucar.edu/downloads/netcdf/ftp/${name}.tar.gz";
-    sha256 = "0hi61cdihwwvz5jz1l7yq712j7ca1cj4bhr8x0x7c2vlb1s9biw9";
+    url = "https://www.unidata.ucar.edu/downloads/${pname}/ftp/${pname}-c-${version}.tar.gz";
+    sha256 = "0p21smfmb6hif0xb67zr7snq7z53m78jwwsysw5467skswbdyprk";
   };
 
   postPatch = ''
