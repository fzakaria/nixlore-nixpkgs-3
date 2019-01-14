From: "Will Dietz" <w@wdtz.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] openblas: simplify a bit, fix doCheck so tests are enabled non-cross.
Date: Mon, 14 Jan 2019 22:50:30 +0000
Message-ID: <53972.patch.47ea5ad5a2fd@nixpkgs.nixlore.dev>
In-Reply-To: <53972@nixpkgs.nixlore.dev>
References: <53972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53972/commits/47ea5ad5a2fd0b53e565a9be1e157eda2e765894
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* doCheck should be 'true' in (at least) the non-cross case,
  this looks like an inverted check that's largely benign
* doCheck will be set to 'false' in the cross case anyway,
  makeDerivation does this IIRC
* targetPrefix can be used without checking, probably by design

Derivation hash does change but no "real" functionality change intended.
---
 .../development/libraries/science/math/openblas/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/libraries/science/math/openblas/default.nix b/pkgs/development/libraries/science/math/openblas/default.nix
index e4c05896125e..8b9d1d7fc8c6 100644
--- a/pkgs/development/libraries/science/math/openblas/default.nix
+++ b/pkgs/development/libraries/science/math/openblas/default.nix
@@ -117,8 +117,8 @@ stdenv.mkDerivation rec {
 
   makeFlags =
     [
-      "FC=${optionalString (stdenv.hostPlatform != stdenv.buildPlatform) stdenv.cc.targetPrefix}gfortran"
-      "CC=${optionalString (stdenv.hostPlatform != stdenv.buildPlatform) stdenv.cc.targetPrefix}cc"
+      "FC=${stdenv.cc.targetPrefix}gfortran"
+      "CC=${stdenv.cc.targetPrefix}cc"
       ''PREFIX="''$(out)"''
       "NUM_THREADS=64"
       "INTERFACE64=${if blas64 then "1" else "0"}"
@@ -128,7 +128,7 @@ stdenv.mkDerivation rec {
     ++ stdenv.lib.optionals (stdenv.hostPlatform != stdenv.buildPlatform) [ "NO_BINARY_MODE=1" "HOSTCC=cc" "CROSS=1" ]
     ++ mapAttrsToList (var: val: var + "=" + val) config;
 
-  doCheck = stdenv.hostPlatform != stdenv.buildPlatform;
+  doCheck = true;
   checkTarget = "tests";
 
   postInstall = ''
