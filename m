From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 52/54] openblas: use meta.cmakeConfigModules, standardize test name
Date: Fri, 25 Dec 2026 13:44:51 +0000
Message-ID: <607221.patch.ce22e4a8f239@nixpkgs.nixlore.dev>
In-Reply-To: <607221@nixpkgs.nixlore.dev>
References: <607221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607221/commits/ce22e4a8f239fbbb5782cde3de1af12f7ed0e2bd
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261225134451.g7Xaz_iPIOe2NZxMCsb65miFqYkDBgXKwNkmGcvbzX8@z>

---
 pkgs/development/libraries/science/math/openblas/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/science/math/openblas/default.nix b/pkgs/development/libraries/science/math/openblas/default.nix
index cd44fcbb6fba..93ca84deb240 100644
--- a/pkgs/development/libraries/science/math/openblas/default.nix
+++ b/pkgs/development/libraries/science/math/openblas/default.nix
@@ -334,9 +334,8 @@ stdenv.mkDerivation (finalAttrs: {
     pkg-config = testers.hasPkgConfigModules {
       package = finalAttrs.finalPackage;
     };
-    cmake = testers.hasCmakeConfigModules {
+    cmake-config = testers.hasCmakeConfigModules {
       package = finalAttrs.finalPackage;
-      moduleNames = [ "OpenBLAS" ];
     };
     aarch64-multiplatform = pkgsCross.aarch64-multiplatform.openblas;
   };
@@ -355,5 +354,6 @@ stdenv.mkDerivation (finalAttrs: {
       "cblas"
       "lapack"
     ];
+    cmakeConfigModules = [ "OpenBLAS" ];
   };
 })
