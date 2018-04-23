From: "Timo Kaufmann" <timokau@zoho.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fflas-ffpack: Drop liblapack dependency
Date: Mon, 23 Apr 2018 19:57:44 +0000
Message-ID: <39384.patch.5d2671de81a4@nixpkgs.nixlore.dev>
In-Reply-To: <39384@nixpkgs.nixlore.dev>
References: <39384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39384/commits/5d2671de81a4fde5be8d4bf9ee8caf3d2e3a3c66
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/fflas-ffpack/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/libraries/fflas-ffpack/default.nix b/pkgs/development/libraries/fflas-ffpack/default.nix
index 82ece22b7c7d..5f99f35a1599 100644
--- a/pkgs/development/libraries/fflas-ffpack/default.nix
+++ b/pkgs/development/libraries/fflas-ffpack/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, fetchFromGitHub, autoreconfHook, givaro, pkgconfig, openblas, liblapack
+{ stdenv, fetchFromGitHub, autoreconfHook, givaro, pkgconfig, openblas
 , gmpxx
 , optimize ? false # impure
 }:
@@ -19,10 +19,10 @@ stdenv.mkDerivation rec {
     autoreconfHook
     pkgconfig
   ] ++ stdenv.lib.optionals doCheck checkInputs;
-  buildInputs = [ givaro (liblapack.override {shared = true;}) openblas];
+  buildInputs = [ givaro openblas];
   configureFlags = [
     "--with-blas-libs=-lopenblas"
-    "--with-lapack-libs=-llapack"
+    "--with-lapack-libs=-lopenblas"
   ] ++ stdenv.lib.optionals (!optimize) [
     # disable SIMD instructions (which are enabled *when available* by default)
     "--disable-sse"
