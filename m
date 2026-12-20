From: "kinnrai" <me@kinnrai.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] jolt-physics: add optional Metal support
Date: Sun, 20 Dec 2026 20:34:34 +0000
Message-ID: <605195.patch.b9574043e561@nixpkgs.nixlore.dev>
In-Reply-To: <605195@nixpkgs.nixlore.dev>
References: <605195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605195/commits/b9574043e5619112f7196b1e1f77255056028e33
X-GitHub-Login: kinnrai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/jo/jolt-physics/package.nix | 49 +++++++++++++++++++++---
 1 file changed, 44 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/jo/jolt-physics/package.nix b/pkgs/by-name/jo/jolt-physics/package.nix
index f25171ad89f1..f657444fd5a6 100644
--- a/pkgs/by-name/jo/jolt-physics/package.nix
+++ b/pkgs/by-name/jo/jolt-physics/package.nix
@@ -1,11 +1,20 @@
 {
   lib,
+  apple-sdk_15,
   cmake,
+  darwin,
+  directx-shader-compiler,
   fetchFromGitHub,
   nix-update-script,
+  spirv-cross,
   stdenv,
+  withMetal ? false,
+  xcode ? darwin.xcode,
 }:
 
+let
+  metalBin = "${xcode}/Contents/Developer/Toolchains/XcodeDefault.xctoolchain/usr/bin";
+in
 stdenv.mkDerivation (finalAttrs: {
   pname = "jolt-physics";
   version = "5.6.0";
@@ -24,14 +33,44 @@ stdenv.mkDerivation (finalAttrs: {
 
   nativeBuildInputs = [
     cmake
+  ]
+  ++ lib.optionals withMetal [
+    # Jolt translates HLSL compute shaders to Metal via SPIR-V.
+    directx-shader-compiler
+    spirv-cross
   ];
 
-  # Metal requires Apple's proprietary shader compiler.
-  cmakeFlags = lib.optionals stdenv.hostPlatform.isDarwin [
-    (lib.cmakeBool "JPH_USE_MTL" false)
+  # The default macOS SDK in nixpkgs (14.4) lacks MTLPipelineOptionBindingInfo.
+  buildInputs = lib.optional withMetal apple-sdk_15;
+
+  # Metal requires Apple's proprietary shader compiler,
+  # which is only available through a manually downloaded Xcode.
+  cmakeFlags = lib.optionals stdenv.hostPlatform.isDarwin (
+    [
+      (lib.cmakeBool "JPH_USE_MTL" withMetal)
+    ]
     # Without Metal, UnitTests needs an explicit CoreFoundation link for CFBundle.
-    (lib.cmakeFeature "CMAKE_EXE_LINKER_FLAGS" "-framework CoreFoundation")
-  ];
+    ++ lib.optional (!withMetal) (lib.cmakeFeature "CMAKE_EXE_LINKER_FLAGS" "-framework CoreFoundation")
+    ++ lib.optionals withMetal [
+      # Enabling Metal also enables Samples and JoltViewer,
+      # which require additional shader compilation via xcrun.
+      (lib.cmakeBool "TARGET_SAMPLES" false)
+      (lib.cmakeBool "TARGET_VIEWER" false)
+    ]
+  );
+
+  ${if withMetal then "postPatch" else null} = ''
+    substituteInPlace Jolt/Jolt.cmake \
+      --replace-fail 'xcrun -sdk ''${METAL_SDK_TARGET} metal -c' "${metalBin}/metal -isysroot $SDKROOT -c" \
+      --replace-fail 'xcrun -sdk ''${METAL_SDK_TARGET} metallib' "${metalBin}/metallib"
+  '';
+
+  ${if withMetal then "postInstall" else null} = ''
+    test -s "$out/share/Jolt/Shaders/Jolt.metallib"
+    # Restore the original CMake file to avoid retaining Xcode and the SDK
+    # in the runtime closure.
+    cp "${finalAttrs.src}/Jolt/Jolt.cmake" "$out/include/Jolt/Jolt.cmake"
+  '';
 
   passthru.updateScript = nix-update-script { };
 
