From: "Anund" <anundm@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 35/67] rocmPackages_10.rocfft: 7.2.4 -> 10.0
Date: Mon, 07 Dec 2026 13:05:21 +0000
Message-ID: <598757.patch.2099abc71bf5@nixpkgs.nixlore.dev>
In-Reply-To: <598757@nixpkgs.nixlore.dev>
References: <598757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598757/commits/2099abc71bf574e6272a28067c1db1673e5b66ad
X-GitHub-Login: anund
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261207130521.4W0X_QvIEeLmHepYgPV6Vwu6bQ_aR9MSLlyH-fZEDdA@z>

---
 pkgs/development/rocm-modules/10/default.nix  |  2 +-
 .../0001-include-c-as-a-compile-target.patch  | 25 +++++++++++++++++
 .../rocm-modules/10/rocfft/default.nix        | 27 ++++++++++++-------
 .../10/rocfft/log-every-n-aot-jobs.patch      | 22 +++++++++------
 4 files changed, 57 insertions(+), 19 deletions(-)
 create mode 100644 pkgs/development/rocm-modules/10/rocfft/0001-include-c-as-a-compile-target.patch

diff --git a/pkgs/development/rocm-modules/10/default.nix b/pkgs/development/rocm-modules/10/default.nix
index f1562d0129a7..03244553babb 100644
--- a/pkgs/development/rocm-modules/10/default.nix
+++ b/pkgs/development/rocm-modules/10/default.nix
@@ -119,7 +119,7 @@ let
 
       hiprand = self.callPackage ./hiprand { };
 
-      #rocfft = self.callPackage ./rocfft { };
+      rocfft = self.callPackage ./rocfft { };
 
       rccl = self.callPackage ./rccl { };
 
diff --git a/pkgs/development/rocm-modules/10/rocfft/0001-include-c-as-a-compile-target.patch b/pkgs/development/rocm-modules/10/rocfft/0001-include-c-as-a-compile-target.patch
new file mode 100644
index 000000000000..9603e104869b
--- /dev/null
+++ b/pkgs/development/rocm-modules/10/rocfft/0001-include-c-as-a-compile-target.patch
@@ -0,0 +1,25 @@
+From 02bf082679f83f09f15c8fee62dc119a8b53c933 Mon Sep 17 00:00:00 2001
+From: Anund <anundm@gmail.com>
+Date: Sun, 29 Nov 2026 01:23:22 +1100
+Subject: [PATCH] include c as a compile target
+
+---
+ CMakeLists.txt | 2 +-
+ 1 file changed, 1 insertion(+), 1 deletion(-)
+
+diff --git a/CMakeLists.txt b/CMakeLists.txt
+index 63a59fd633a..2250136acdd 100644
+--- a/CMakeLists.txt
++++ b/CMakeLists.txt
+@@ -40,7 +40,7 @@ if( NOT DEFINED CMAKE_CONFIGURATION_TYPES AND NOT DEFINED CMAKE_BUILD_TYPE )
+     "Choose the type of build, options are: None Debug Release RelWithDebInfo MinSizeRel." )
+ endif()
+ 
+-project( rocfft-clients-tests LANGUAGES CXX )
++project( rocfft-clients-tests LANGUAGES C CXX )
+ 
+ set(CMAKE_CXX_STANDARD 20)
+ 
+-- 
+2.56.0
+
diff --git a/pkgs/development/rocm-modules/10/rocfft/default.nix b/pkgs/development/rocm-modules/10/rocfft/default.nix
index c48529ac5a83..f4ab184b8711 100644
--- a/pkgs/development/rocm-modules/10/rocfft/default.nix
+++ b/pkgs/development/rocm-modules/10/rocfft/default.nix
@@ -20,17 +20,17 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "rocfft${clr.gpuArchSuffix}";
-  version = "7.2.4";
+  version = "10.0";
 
   src = fetchFromGitHub {
     owner = "ROCm";
     repo = "rocm-libraries";
-    tag = "rocm-${finalAttrs.version}";
+    tag = "therock-${finalAttrs.version}";
     sparseCheckout = [
       "projects/rocfft"
       "shared"
     ];
-    hash = "sha256-RjWMzLX0nBA8ClweJ8YgRTn+Nzt/VUkOoSw3jMQ3IWg=";
+    hash = "sha256-k3sD3a9zO6FDKbSY953wDvRI2925n0+fTWJqCPd5zSI=";
   };
   sourceRoot = "${finalAttrs.src.name}/projects/rocfft";
 
@@ -69,7 +69,7 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   passthru = {
-    test = stdenv.mkDerivation {
+    tests.clientsTest = stdenv.mkDerivation {
       pname = "${finalAttrs.pname}-test";
       inherit (finalAttrs) version src;
 
@@ -81,6 +81,16 @@ stdenv.mkDerivation (finalAttrs: {
         rocm-cmake
       ];
 
+      patches = [
+        # rocfft_c cannot be found likely goes away with theroc-10.1
+        # See: https://github.com/ROCm/rocm-libraries/commit/62657e82b4d51af4f04ec7f0c1e8aeeaf0923e0b#diff-cbd2382f8172870b14798d0e04898eb3c9ccd7f05ac54609f952e90c92bfc8ec
+        ./0001-include-c-as-a-compile-target.patch
+      ];
+
+      cmakeFlags = [
+        (lib.cmakeFeature "SQLITE_USE_SYSTEM_PACKAGE" "ON")
+      ];
+
       buildInputs = [
         boost
         fftw
@@ -88,21 +98,18 @@ stdenv.mkDerivation (finalAttrs: {
         finalAttrs.finalPackage
         gtest
         openmp
+        python3
         rocrand
         hiprand
+        sqlite
       ];
-
-      postInstall = ''
-        rm -r "$out/lib/fftw"
-        rmdir "$out/lib"
-      '';
     };
 
     benchmark = stdenv.mkDerivation {
       pname = "${finalAttrs.pname}-benchmark";
       inherit (finalAttrs) version src;
 
-      sourceRoot = "${finalAttrs.src.name}/projects/rocfft/clients/rider";
+      sourceRoot = "${finalAttrs.src.name}/projects/rocfft/clients/bench";
 
       nativeBuildInputs = [
         cmake
diff --git a/pkgs/development/rocm-modules/10/rocfft/log-every-n-aot-jobs.patch b/pkgs/development/rocm-modules/10/rocfft/log-every-n-aot-jobs.patch
index 266f495d3e7c..7f939f4372d8 100644
--- a/pkgs/development/rocm-modules/10/rocfft/log-every-n-aot-jobs.patch
+++ b/pkgs/development/rocm-modules/10/rocfft/log-every-n-aot-jobs.patch
@@ -1,11 +1,11 @@
-diff --git a/library/src/rocfft_aot_helper.cpp b/library/src/rocfft_aot_helper.cpp
-index f0a889f4..452eb37f 100644
+diff --git a/projects/rocfft/library/src/rocfft_aot_helper.cpp b/projects/rocfft/library/src/rocfft_aot_helper.cpp
+index 2805efb2d0c..b052cf7b6a7 100644
 --- a/library/src/rocfft_aot_helper.cpp
 +++ b/library/src/rocfft_aot_helper.cpp
-@@ -771,26 +771,22 @@ int main(int argc, char** argv)
+@@ -786,15 +786,18 @@ int main(int argc, char** argv)
      for(size_t i = 0; i < NUM_THREADS; ++i)
      {
-         threads.emplace_back([&queue, &gpu_archs]() {
+         threads.emplace_back([&queue, &gpu_archs, &rtc_helper]() {
 +            int compile_count = 0;
              while(true)
              {
@@ -20,15 +20,21 @@ index f0a889f4..452eb37f 100644
 -                    if(item.sol_arch_name.empty())
 +                    if(item.sol_arch_name.empty() || gpu_arch.find(item.sol_arch_name) != std::string::npos)
                      {
-                         RTCCache::cached_compile(
-                             item.kernel_name, gpu_arch, item.generate_src, generator_sum());
+                         RTCCache::cached_compile(item.kernel_name,
+                                                  gpu_arch,
+@@ -802,16 +805,6 @@ int main(int argc, char** argv)
+                                                  generator_sum(),
+                                                  rtc_helper);
                      }
 -                    else if(gpu_arch.find(item.sol_arch_name) != std::string::npos)
 -                    {
 -                        // std::cout << "arch: " << gpu_arch
 -                        //           << ", solution-kernel: " << item.kernel_name << std::endl;
--                        RTCCache::cached_compile(
--                            item.kernel_name, gpu_arch, item.generate_src, generator_sum());
+-                        RTCCache::cached_compile(item.kernel_name,
+-                                                 gpu_arch,
+-                                                 item.generate_src,
+-                                                 generator_sum(),
+-                                                 rtc_helper);
 -                    }
                  }
              }
