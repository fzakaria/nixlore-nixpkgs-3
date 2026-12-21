From: =?utf-8?q?=C4=B0lkecan_Bozdo=C4=9Fan?= <ilkecan@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] vulkan-tools: add mock driver output and test
Date: Mon, 21 Dec 2026 12:26:29 +0000
Message-ID: <605492.patch.3d5dbf8fe09a@nixpkgs.nixlore.dev>
In-Reply-To: <605492@nixpkgs.nixlore.dev>
References: <605492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605492/commits/3d5dbf8fe09ac03d51c739f0a185c4b14f98a2e9
X-GitHub-Login: ilkecan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Use upstream's mock driver, which reports a fake GPU, to test vulkaninfo
and the cube demos in the sandbox.

The driver goes into a separate mock output that is not installed by
default, since the Vulkan loader would otherwise find it in profiles
like any other driver.
---
 pkgs/by-name/vu/vulkan-tools/package.nix      | 24 +++++++++-
 .../vu/vulkan-tools/test-mock-driver.nix      | 46 +++++++++++++++++++
 2 files changed, 68 insertions(+), 2 deletions(-)
 create mode 100644 pkgs/by-name/vu/vulkan-tools/test-mock-driver.nix

diff --git a/pkgs/by-name/vu/vulkan-tools/package.nix b/pkgs/by-name/vu/vulkan-tools/package.nix
index 1cee2f471780..0b0cc317a5ea 100644
--- a/pkgs/by-name/vu/vulkan-tools/package.nix
+++ b/pkgs/by-name/vu/vulkan-tools/package.nix
@@ -1,6 +1,7 @@
 {
   lib,
   stdenv,
+  callPackage,
   fetchFromGitHub,
   fetchpatch2,
   cmake,
@@ -33,6 +34,11 @@ stdenv.mkDerivation (finalAttrs: {
   __structuredAttrs = true;
   strictDeps = true;
 
+  outputs = [
+    "out"
+    "mock"
+  ];
+
   patches = [
     # https://github.com/KhronosGroup/Vulkan-Tools/pull/1304
     ./wayland-scanner-find-program.patch
@@ -45,6 +51,11 @@ stdenv.mkDerivation (finalAttrs: {
     })
   ];
 
+  postPatch = ''
+    substituteInPlace icd/VkICD_mock_icd.json.in \
+      --replace-fail @JSON_LIBRARY_PATH@ $mock/lib/libVkICD_mock_icd${stdenv.hostPlatform.extensions.sharedLibrary}
+  '';
+
   nativeBuildInputs = [
     cmake
     pkg-config
@@ -71,6 +82,12 @@ stdenv.mkDerivation (finalAttrs: {
     moltenvk.dev
   ];
 
+  # Keep the mock driver out of profiles, where the Vulkan loader would find it.
+  postInstall = ''
+    moveToOutput lib/libVkICD_mock_icd${stdenv.hostPlatform.extensions.sharedLibrary} $mock
+    moveToOutput share/vulkan/icd.d $mock
+  '';
+
   # The tools dlopen these libraries, so they are not on the runpath by default.
   postFixup = lib.optionalString stdenv.hostPlatform.isElf ''
     patchelf $out/bin/vulkaninfo --add-rpath ${lib.makeLibraryPath [ vulkan-loader ]}
@@ -85,8 +102,7 @@ stdenv.mkDerivation (finalAttrs: {
   '';
 
   cmakeFlags = [
-    # Don't build the mock ICD as it may get used instead of other drivers, if installed
-    (lib.cmakeBool "BUILD_ICD" false)
+    (lib.cmakeBool "INSTALL_ICD" true)
     # Hide dev warnings that are useless for packaging
     "-Wno-dev"
   ]
@@ -97,6 +113,10 @@ stdenv.mkDerivation (finalAttrs: {
     (lib.cmakeBool "BUILD_CUBE" false)
   ];
 
+  passthru.tests.mock-driver = callPackage ./test-mock-driver.nix {
+    vulkan-tools = finalAttrs.finalPackage;
+  };
+
   meta = {
     description = "Khronos official Vulkan Tools and Utilities";
     longDescription = ''
diff --git a/pkgs/by-name/vu/vulkan-tools/test-mock-driver.nix b/pkgs/by-name/vu/vulkan-tools/test-mock-driver.nix
new file mode 100644
index 000000000000..40e64046487b
--- /dev/null
+++ b/pkgs/by-name/vu/vulkan-tools/test-mock-driver.nix
@@ -0,0 +1,46 @@
+{
+  lib,
+  stdenv,
+  runCommand,
+  vulkan-tools,
+  weston,
+  xvfb-run,
+}:
+
+# Upstream's mock driver reports a fake GPU, so the tools can run without one.
+runCommand "vulkan-tools-test-mock-driver"
+  {
+    nativeBuildInputs = [
+      vulkan-tools
+    ]
+    ++ lib.optionals stdenv.hostPlatform.isLinux [
+      weston
+      xvfb-run
+    ];
+    env.VK_DRIVER_FILES = "${vulkan-tools.mock}/share/vulkan/icd.d/VkICD_mock_icd.json";
+  }
+  (
+    ''
+      vulkaninfo --summary | grep "Vulkan Mock Device"
+    ''
+    + lib.optionalString stdenv.hostPlatform.isLinux ''
+      for cube in vkcube vkcubepp; do
+        for wsi in xcb xlib; do
+          xvfb-run -a $cube --wsi $wsi --c 20
+        done
+      done
+
+      export XDG_RUNTIME_DIR=$(mktemp -d)
+      # weston succeeds even if its program fails, hence the marker file.
+      weston --backend=headless -- bash -ec '
+        for cube in vkcube vkcubepp; do
+          $cube --wsi wayland --c 20
+        done
+        touch wayland-passed
+      '
+      test -e wayland-passed
+    ''
+    + ''
+      touch $out
+    ''
+  )
