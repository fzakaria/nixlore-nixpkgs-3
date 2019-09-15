From: "Markus Kowalewski" <markus.kowalewski@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] liblapack: remove optimized blas flag.
Date: Sun, 15 Sep 2019 10:13:26 +0000
Message-ID: <68832.patch.ecd20d2166dd@nixpkgs.nixlore.dev>
In-Reply-To: <68832@nixpkgs.nixlore.dev>
References: <68832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68832/commits/ecd20d2166ddd4f7d846518e5c794dccb9437f40
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This cmake flag has no effect since no external blas
library is provided in the build inputs.
---
 pkgs/development/libraries/science/math/liblapack/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/libraries/science/math/liblapack/default.nix b/pkgs/development/libraries/science/math/liblapack/default.nix
index 82e12cd57b3e..076376dc3c15 100644
--- a/pkgs/development/libraries/science/math/liblapack/default.nix
+++ b/pkgs/development/libraries/science/math/liblapack/default.nix
@@ -23,7 +23,6 @@ stdenv.mkDerivation {
   nativeBuildInputs = [ python2 ];
 
   cmakeFlags = [
-    "-DUSE_OPTIMIZED_BLAS=ON"
     "-DCMAKE_Fortran_FLAGS=-fPIC"
     "-DLAPACKE=ON"
   ]
