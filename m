From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rocmPackages_10.hipsparse: cleanup cmake flags
Date: Tue, 29 Dec 2026 21:27:55 +0000
Message-ID: <609129.patch.0d19dba7fceb@nixpkgs.nixlore.dev>
In-Reply-To: <609129@nixpkgs.nixlore.dev>
References: <609129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609129/commits/0d19dba7fcebbca29551c9c4211a6e0247a1d644
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: OpenCode (Mistral 5 Flash)
---
 pkgs/development/rocm-modules/10/hipsparse/default.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/rocm-modules/10/hipsparse/default.nix b/pkgs/development/rocm-modules/10/hipsparse/default.nix
index d2f1ebb68dd3..cfc28a315d9c 100644
--- a/pkgs/development/rocm-modules/10/hipsparse/default.nix
+++ b/pkgs/development/rocm-modules/10/hipsparse/default.nix
@@ -71,18 +71,18 @@ stdenv.mkDerivation (finalAttrs: {
   cmakeFlags = [
     # Manually define CMAKE_INSTALL_<DIR>
     # See: https://github.com/NixOS/nixpkgs/pull/197838
-    "-DCMAKE_INSTALL_BINDIR=bin"
-    "-DCMAKE_INSTALL_LIBDIR=lib"
-    "-DCMAKE_INSTALL_INCLUDEDIR=include"
+    (lib.cmakeFeature "CMAKE_INSTALL_BINDIR" "bin")
+    (lib.cmakeFeature "CMAKE_INSTALL_LIBDIR" "lib")
+    (lib.cmakeFeature "CMAKE_INSTALL_INCLUDEDIR" "include")
     (lib.cmakeBool "BUILD_CLIENTS_TESTS" buildTests)
     (lib.cmakeBool "BUILD_CLIENTS_BENCHMARKS" buildBenchmarks)
     (lib.cmakeBool "BUILD_CLIENTS_SAMPLES" buildSamples)
   ]
   ++ lib.optionals (gpuTargets != [ ]) [
-    "-DAMDGPU_TARGETS=${lib.concatStringsSep ";" gpuTargets}"
+    (lib.cmakeFeature "AMDGPU_TARGETS" (lib.concatStringsSep ";" gpuTargets))
   ]
   ++ lib.optionals buildTests [
-    "-DCMAKE_MATRICES_DIR=matrices"
+    (lib.cmakeFeature "CMAKE_MATRICES_DIR" "matrices")
   ];
 
   # We have to manually generate the matrices
