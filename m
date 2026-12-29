From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] rocmPackages_10.hipblas: cleanup cmake flags
Date: Tue, 29 Dec 2026 21:27:56 +0000
Message-ID: <609130.patch.a2eb6a23ae28@nixpkgs.nixlore.dev>
In-Reply-To: <609130@nixpkgs.nixlore.dev>
References: <609130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609130/commits/a2eb6a23ae284ebd21a0774517a9cc8a6b6df7c1
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: OpenCode (Mistral 5 Flash)
---
 .../rocm-modules/10/hipblas/default.nix       | 28 +++++++++----------
 1 file changed, 14 insertions(+), 14 deletions(-)

diff --git a/pkgs/development/rocm-modules/10/hipblas/default.nix b/pkgs/development/rocm-modules/10/hipblas/default.nix
index 1eeeaaf5a67d..5568f8b50701 100644
--- a/pkgs/development/rocm-modules/10/hipblas/default.nix
+++ b/pkgs/development/rocm-modules/10/hipblas/default.nix
@@ -90,31 +90,31 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   cmakeFlags = [
-    "-DCMAKE_CXX_COMPILER=${lib.getExe' clr "amdclang++"}"
+    (lib.cmakeFeature "CMAKE_CXX_COMPILER" (lib.getExe' clr "amdclang++"))
     # Manually define CMAKE_INSTALL_<DIR>
     # See: https://github.com/NixOS/nixpkgs/pull/197838
-    "-DCMAKE_INSTALL_BINDIR=bin"
-    "-DCMAKE_INSTALL_LIBDIR=lib"
-    "-DCMAKE_INSTALL_INCLUDEDIR=include"
-    "-DBUILD_WITH_SOLVER=ON"
-    "-DGPU_TARGETS=${rocblas.amdgpu_targets}"
+    (lib.cmakeFeature "CMAKE_INSTALL_BINDIR" "bin")
+    (lib.cmakeFeature "CMAKE_INSTALL_LIBDIR" "lib")
+    (lib.cmakeFeature "CMAKE_INSTALL_INCLUDEDIR" "include")
+    (lib.cmakeBool "BUILD_WITH_SOLVER" true)
+    (lib.cmakeFeature "GPU_TARGETS" rocblas.amdgpu_targets)
   ]
   ++ lib.optionals (buildTests || buildBenchmarks) [
-    "-DBLA_PREFER_PKGCONFIG=ON"
-    "-DBLA_PKGCONFIG_BLAS=openblas"
-    "-DBLA_PKGCONFIG_LAPACK=openblas"
+    (lib.cmakeBool "BLA_PREFER_PKGCONFIG" true)
+    (lib.cmakeFeature "BLA_PKGCONFIG_BLAS" "openblas")
+    (lib.cmakeFeature "BLA_PKGCONFIG_LAPACK" "openblas")
     # test cmake doesn't seem to propagate these flags
-    "-DCMAKE_C_FLAGS=-I${openblas.dev}/include"
-    "-DCMAKE_CXX_FLAGS=-I${openblas.dev}/include"
+    (lib.cmakeFeature "CMAKE_C_FLAGS" "-I${lib.getDev openblas}/include")
+    (lib.cmakeFeature "CMAKE_CXX_FLAGS" "-I${lib.getDev openblas}/include")
   ]
   ++ lib.optionals buildTests [
-    "-DBUILD_CLIENTS_TESTS=ON"
+    (lib.cmakeBool "BUILD_CLIENTS_TESTS" true)
   ]
   ++ lib.optionals buildBenchmarks [
-    "-DBUILD_CLIENTS_BENCHMARKS=ON"
+    (lib.cmakeBool "BUILD_CLIENTS_BENCHMARKS" true)
   ]
   ++ lib.optionals buildSamples [
-    "-DBUILD_CLIENTS_SAMPLES=ON"
+    (lib.cmakeBool "BUILD_CLIENTS_SAMPLES" true)
   ];
 
   postInstall =
