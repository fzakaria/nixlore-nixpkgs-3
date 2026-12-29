From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] rocmPackages_10.hipblas: enable __structuredAttrs and strictDeps
Date: Tue, 29 Dec 2026 21:27:55 +0000
Message-ID: <609130.patch.a9c6105745b7@nixpkgs.nixlore.dev>
In-Reply-To: <609130@nixpkgs.nixlore.dev>
References: <609130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609130/commits/a9c6105745b7e68dbc72dacb58c139624c52c7b8
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/rocm-modules/10/hipblas/default.nix | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/rocm-modules/10/hipblas/default.nix b/pkgs/development/rocm-modules/10/hipblas/default.nix
index cde4c0f2318d..1eeeaaf5a67d 100644
--- a/pkgs/development/rocm-modules/10/hipblas/default.nix
+++ b/pkgs/development/rocm-modules/10/hipblas/default.nix
@@ -29,6 +29,9 @@ stdenv.mkDerivation (finalAttrs: {
   pname = "hipblas";
   version = "10.0";
 
+  __structuredAttrs = true;
+  strictDeps = true;
+
   outputs = [
     "out"
   ]
@@ -60,21 +63,22 @@ stdenv.mkDerivation (finalAttrs: {
   '';
 
   nativeBuildInputs = [
-    cmake
-    rocm-cmake
     clr
+    cmake
     gfortran
     pkg-config
+    python3
   ];
 
   propagatedBuildInputs = [ hipblas-common ];
 
   buildInputs = [
+    clr
     rocblas
     rocprim
     rocsparse
     rocsolver
-    python3
+    rocm-cmake
     openmp
   ]
   ++ lib.optionals buildTests [
