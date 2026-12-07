From: "Anund" <anundm@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 37/67] rocmPackages_10.rocprof-compute-viewer: 7.2.4 -> 10.0
Date: Mon, 07 Dec 2026 13:05:23 +0000
Message-ID: <598757.patch.58f5f2941c20@nixpkgs.nixlore.dev>
In-Reply-To: <598757@nixpkgs.nixlore.dev>
References: <598757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598757/commits/58f5f2941c203cb8ccd751d4adcfc7ec9c982cb1
X-GitHub-Login: anund
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261207130523.7Z4_JhVvBvz_qFNhfhzUoPawiAKocIuMggSyLSxQWyo@z>

---
 pkgs/development/rocm-modules/10/default.nix       |  2 +-
 .../10/rocprof-compute-viewer/default.nix          | 14 ++++++++++++--
 2 files changed, 13 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/rocm-modules/10/default.nix b/pkgs/development/rocm-modules/10/default.nix
index 2e5e7bc6c399..34718c0bc0dc 100644
--- a/pkgs/development/rocm-modules/10/default.nix
+++ b/pkgs/development/rocm-modules/10/default.nix
@@ -99,7 +99,7 @@ let
       };
       #rocprofiler-sdk = self.callPackage ./rocprofiler-sdk { };
 
-      #rocprof-compute-viewer = self.callPackage ./rocprof-compute-viewer { };
+      rocprof-compute-viewer = self.callPackage ./rocprof-compute-viewer { };
 
       rocprof-trace-decoder = self.callPackage ./rocprof-trace-decoder { };
 
diff --git a/pkgs/development/rocm-modules/10/rocprof-compute-viewer/default.nix b/pkgs/development/rocm-modules/10/rocprof-compute-viewer/default.nix
index 120f6e037bab..aae4778d27bb 100644
--- a/pkgs/development/rocm-modules/10/rocprof-compute-viewer/default.nix
+++ b/pkgs/development/rocm-modules/10/rocprof-compute-viewer/default.nix
@@ -6,17 +6,18 @@
   ninja,
   nix-update-script,
   qt6,
+  rocprof-trace-decoder,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "rocprof-compute-viewer";
-  version = "0.1.6";
+  version = "0.2.1";
 
   src = fetchFromGitHub {
     owner = "ROCm";
     repo = "rocprof-compute-viewer";
     tag = finalAttrs.version;
-    hash = "sha256-hjwqU5TxV4p2EjGy5haQfQqItVtYMI7i/VIfrKZvqhE=";
+    hash = "sha256-pZLolbSnNzFnCOCUqo/UHhQpCiZggh+JA3D+4SbZ4jM=";
   };
 
   __structuredAttrs = true;
@@ -30,6 +31,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   buildInputs = [
     qt6.qtbase
+    rocprof-trace-decoder
   ];
 
   # tries to use qt_deploy_runtime_dependencies, but wrapQtAppsHook
@@ -37,11 +39,19 @@ stdenv.mkDerivation (finalAttrs: {
   postPatch = ''
     substituteInPlace CMakeLists.txt \
       --replace-fail 'install(SCRIPT ''${deploy_script})' ""
+
+    # -static taget is not present in /cmake for rocprof-trace-decoder
+    substituteInPlace CMakeLists.txt \
+      --replace-fail \
+        'target_link_libraries(''${PROJECT_NAME} PRIVATE rocprof-trace-decoder::rocprof-trace-decoder-static)' \
+        'target_link_libraries(''${PROJECT_NAME} PRIVATE rocprof-trace-decoder::rocprof-trace-decoder)'
   '';
 
   cmakeFlags = [
     (lib.cmakeFeature "QT_VERSION_MAJOR" "6")
     (lib.cmakeBool "RCV_DISABLE_OPENGL" true)
+    (lib.cmakeFeature "ROCM_PATH" "${rocprof-trace-decoder}")
+    (lib.cmakeFeature "TRACE_DECODER_ROOT" "${rocprof-trace-decoder}")
   ];
 
   passthru.updateScript = nix-update-script { };
