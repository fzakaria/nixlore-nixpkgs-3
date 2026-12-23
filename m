From: "Keenan Weaver" <keenanweaver@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] lact: link libdrm instead of patching rpaths
Date: Wed, 23 Dec 2026 19:21:36 +0000
Message-ID: <606584.patch.94f9c3ece89c@nixpkgs.nixlore.dev>
In-Reply-To: <606584@nixpkgs.nixlore.dev>
References: <606584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606584/commits/94f9c3ece89c1f67c2d78a2556575c9c941e0e78
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.6)
---
 pkgs/by-name/la/lact/package.nix | 36 ++------------------------------
 1 file changed, 2 insertions(+), 34 deletions(-)

diff --git a/pkgs/by-name/la/lact/package.nix b/pkgs/by-name/la/lact/package.nix
index 226fb0cc94d8..6314bd5b2566 100644
--- a/pkgs/by-name/la/lact/package.nix
+++ b/pkgs/by-name/la/lact/package.nix
@@ -1,7 +1,6 @@
 {
   lib,
   rustPlatform,
-  stdenv,
   fetchFromGitHub,
   pkg-config,
   wrapGAppsHook4,
@@ -12,8 +11,6 @@
   libadwaita,
   libdisplay-info,
   libdrm,
-  ocl-icd,
-  vulkan-loader,
   vulkan-tools,
   coreutils,
   systemdMinimal,
@@ -54,8 +51,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
     libadwaita
     libdisplay-info
     libdrm
-    ocl-icd
-    vulkan-loader
     vulkan-tools
     hwdata
     fuse3
@@ -70,21 +65,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
     "--skip=tests::apply_settings"
   ];
 
-  # we do this here so that the binary is usable during integration tests
-  env.RUSTFLAGS = lib.optionalString stdenv.targetPlatform.isElf (
-    lib.concatStringsSep " " [
-      "-C link-arg=-Wl,-rpath,${
-        lib.makeLibraryPath [
-          vulkan-loader
-          libdrm
-          ocl-icd
-        ]
-      }"
-      "-C link-arg=-Wl,--add-needed,${vulkan-loader}/lib/libvulkan.so"
-      "-C link-arg=-Wl,--add-needed,${libdrm}/lib/libdrm.so"
-      "-C link-arg=-Wl,--add-needed,${ocl-icd}/lib/libOpenCL.so"
-    ]
-  );
+  # dlopen'd
+  env.RUSTFLAGS = "-C link-args=-Wl,--push-state,--no-as-needed,-ldrm,--pop-state";
 
   postPatch = ''
     substituteInPlace lact-daemon/src/server/handler.rs \
@@ -124,20 +106,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
     )
   '';
 
-  postFixup = lib.optionalString stdenv.targetPlatform.isElf ''
-    patchelf $out/bin/.lact-wrapped \
-    --add-needed libvulkan.so \
-    --add-needed libdrm.so \
-    --add-needed libOpenCL.so \
-    --add-rpath ${
-      lib.makeLibraryPath [
-        vulkan-loader
-        libdrm
-        ocl-icd
-      ]
-    }
-  '';
-
   passthru.updateScript = nix-update-script { };
   passthru.tests = {
     inherit (nixosTests) lact;
