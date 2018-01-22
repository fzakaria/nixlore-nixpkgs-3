From: "Markus Kowalewski" <markus.kowalewski.uu@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] arpack: remove FFLAGS
Date: Mon, 22 Jan 2018 23:46:04 +0000
Message-ID: <34181.patch.a16880533f33@nixpkgs.nixlore.dev>
In-Reply-To: <34181@nixpkgs.nixlore.dev>
References: <34181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34181/commits/a16880533f3322548495ea8236381d42d780e25c
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/science/math/arpack/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/development/libraries/science/math/arpack/default.nix b/pkgs/development/libraries/science/math/arpack/default.nix
index a7baddad86a9..77cb7cf1f2b6 100644
--- a/pkgs/development/libraries/science/math/arpack/default.nix
+++ b/pkgs/development/libraries/science/math/arpack/default.nix
@@ -21,8 +21,6 @@ stdenv.mkDerivation {
 
   BLAS_LIBS = "-L${openblas}/lib -lopenblas";
 
-  FFLAGS = optional openblas.blas64 "-fdefault-integer-8";
-
   INTERFACE64 = optional openblas.blas64 "1";
 
   preConfigure = ''
