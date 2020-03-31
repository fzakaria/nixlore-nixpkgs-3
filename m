From: "Matthew Bauer" <mjbauer95@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/8] scs: breaks on 64bit blas
Date: Tue, 31 Mar 2020 18:58:44 +0000
Message-ID: <83888.patch.fcf33e24996b@nixpkgs.nixlore.dev>
In-Reply-To: <83888@nixpkgs.nixlore.dev>
References: <83888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83888/commits/fcf33e24996b4cd92a817057b36aeaf86fdb3c7d
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/science/math/scs/default.nix | 2 ++
 pkgs/top-level/release-alternatives.nix                 | 2 +-
 2 files changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/science/math/scs/default.nix b/pkgs/development/libraries/science/math/scs/default.nix
index 7f7171f67e56..2dcb47f11baa 100644
--- a/pkgs/development/libraries/science/math/scs/default.nix
+++ b/pkgs/development/libraries/science/math/scs/default.nix
@@ -1,5 +1,7 @@
 { stdenv, fetchFromGitHub, blas, lapack, gfortran, fixDarwinDylibNames }:
 
+assert (!blas.is64bit) && (!lapack.is64bit);
+
 stdenv.mkDerivation rec {
   pname = "scs";
   version = "2.1.1";
diff --git a/pkgs/top-level/release-alternatives.nix b/pkgs/top-level/release-alternatives.nix
index 230e20417bcc..c31a03c80938 100644
--- a/pkgs/top-level/release-alternatives.nix
+++ b/pkgs/top-level/release-alternatives.nix
@@ -34,7 +34,7 @@ let
   ] ++ lib.optionals allowUnfree [ "magma" ];
   blas64Users = [
     "rspamd" "suitesparse_5_3" "suitesparse_4_4"
-    "suitesparse_4_2" "scs" "petsc" "magma" "cholmod-extra"
+    "suitesparse_4_2" "petsc" "cholmod-extra"
     "arpack" "qrupdate" "iml" "globalarrays" "arrayfire"
     "xfitter" "lammps" "plink-ng" "quantum-espresso"
     "calculix" "csdp" "getdp" "giac" "jags"
