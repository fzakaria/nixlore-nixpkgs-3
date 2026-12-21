From: =?utf-8?q?=C4=B0lkecan_Bozdo=C4=9Fan?= <ilkecan@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] vulkan-tools: fix loading libraries at runtime
Date: Mon, 21 Dec 2026 12:26:27 +0000
Message-ID: <605492.patch.e988e42f19be@nixpkgs.nixlore.dev>
In-Reply-To: <605492@nixpkgs.nixlore.dev>
References: <605492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605492/commits/e988e42f19be5be5bfeaf3de85a833d93a83cb59
X-GitHub-Login: ilkecan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

vkcube and vkcubepp dlopen libxcb, libX11 and libwayland-client, but
nothing put those on their runpath. Unless the Vulkan driver had already
loaded the library, they failed with "Cannot load ... dynamic library".

Add the directories with patchelf after the runpath shrink. This
replaces dontPatchELF, which disabled the shrink altogether just to keep
the Vulkan loader's directory.
---
 pkgs/by-name/vu/vulkan-tools/package.nix | 20 ++++++++++++++------
 1 file changed, 14 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/vu/vulkan-tools/package.nix b/pkgs/by-name/vu/vulkan-tools/package.nix
index 82583b8ba327..1a5f290fe10a 100644
--- a/pkgs/by-name/vu/vulkan-tools/package.nix
+++ b/pkgs/by-name/vu/vulkan-tools/package.nix
@@ -18,9 +18,6 @@
   moltenvk,
 }:
 
-let
-  libraryPath = lib.strings.makeLibraryPath [ vulkan-loader ];
-in
 stdenv.mkDerivation (finalAttrs: {
   pname = "vulkan-tools";
   version = "1.4.363.0";
@@ -68,17 +65,28 @@ stdenv.mkDerivation (finalAttrs: {
     moltenvk.dev
   ];
 
-  dontPatchELF = true;
+  # The tools dlopen these libraries, so they are not on the runpath by default.
+  postFixup = lib.optionalString stdenv.hostPlatform.isElf ''
+    patchelf $out/bin/vulkaninfo --add-rpath ${lib.makeLibraryPath [ vulkan-loader ]}
+    patchelf $out/bin/{vkcube,vkcubepp} --add-rpath ${
+      lib.makeLibraryPath [
+        libx11
+        libxcb
+        vulkan-loader
+        wayland
+      ]
+    }
+  '';
 
   cmakeFlags = [
     # Don't build the mock ICD as it may get used instead of other drivers, if installed
     (lib.cmakeBool "BUILD_ICD" false)
-    # vulkaninfo loads libvulkan using dlopen, so we have to add it manually to RPATH
-    (lib.cmakeFeature "CMAKE_INSTALL_RPATH" libraryPath)
     # Hide dev warnings that are useless for packaging
     "-Wno-dev"
   ]
   ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    # vulkaninfo dlopens libvulkan, so it is not on the rpath by default.
+    (lib.cmakeFeature "CMAKE_INSTALL_RPATH" (lib.makeLibraryPath [ vulkan-loader ]))
     # Don’t build the cube demo because it requires `ibtool`, which is not available in nixpkgs.
     (lib.cmakeBool "BUILD_CUBE" false)
   ];
