From: "Taylor Viti" <tviti@hawaii.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Revert "hdf5-fortran: Mark broken on Darwin"
Date: Tue, 18 Feb 2020 09:21:19 +0000
Message-ID: <80419.patch.2ec176b0c97c@nixpkgs.nixlore.dev>
In-Reply-To: <80419@nixpkgs.nixlore.dev>
References: <80419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80419/commits/2ec176b0c97cc944daf5ca364f6feedf6d62b7e6
X-GitHub-Login: tviti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 8836c4d71b13a3052fc5f360a987dea859c9bf5e.

Closes #79952
---
 pkgs/tools/misc/hdf5/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/tools/misc/hdf5/default.nix b/pkgs/tools/misc/hdf5/default.nix
index 59055e4114a7..b0d69fb98b08 100644
--- a/pkgs/tools/misc/hdf5/default.nix
+++ b/pkgs/tools/misc/hdf5/default.nix
@@ -70,6 +70,5 @@ stdenv.mkDerivation rec {
     license = stdenv.lib.licenses.bsd3; # Lawrence Berkeley National Labs BSD 3-Clause variant
     homepage = https://www.hdfgroup.org/HDF5/;
     platforms = stdenv.lib.platforms.unix;
-    broken = (gfortran != null) && stdenv.isDarwin;
   };
 }
