From: "Frederik Rietdijk" <fridh@fridh.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/9] netcdf: add hdf5 to passthru
Date: Tue, 25 Oct 2016 11:59:39 +0000
Message-ID: <19853.patch.ce439c3b66cb@nixpkgs.nixlore.dev>
In-Reply-To: <19853@nixpkgs.nixlore.dev>
References: <19853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19853/commits/ce439c3b66cbeeacf19c02666a6c0347079c283d
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/netcdf/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/libraries/netcdf/default.nix b/pkgs/development/libraries/netcdf/default.nix
index e7c64b9a76d0..71500c987b39 100644
--- a/pkgs/development/libraries/netcdf/default.nix
+++ b/pkgs/development/libraries/netcdf/default.nix
@@ -20,6 +20,7 @@ in stdenv.mkDerivation rec {
     passthru = {
       mpiSupport = mpiSupport;
       inherit mpi;
+      inherit hdf5;
     };
 
     configureFlags = [
