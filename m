From: "NullString1" <kernd2005@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] plasticity: fix startup crash on 26.2.x
Date: Mon, 14 Dec 2026 12:20:27 +0000
Message-ID: <602300.patch.1d83f81f8b32@nixpkgs.nixlore.dev>
In-Reply-To: <602300@nixpkgs.nixlore.dev>
References: <602300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602300/commits/1d83f81f8b32db752c0f1bd28d9a27dcd98c470a
X-GitHub-Login: NullString1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Plasticity 26.2.x fails to start for two reasons:

1. resources/app.asar.unpacked/.webpack/renderer/pk.node appears to
   verify its own on-disk integrity at startup (mapping the entire file
   read-only before crashing). Patching it via autoPatchelfHook modifies
   its ELF headers and causes the renderer process to crash immediately
   with SIGSEGV (exit code 139). Skip autoPatchelf and stripping on
   pk.node, and provide its runtime library search path via
   LD_LIBRARY_PATH in gappsWrapperArgs.

2. ANGLE's libGLESv2.so fails to dlopen libEGL.so.1 because DT_RUNPATH
   on the main Plasticity binary is not transitive to shared libraries.
   Adding libglvnd to LD_LIBRARY_PATH resolves the GPU process failure.
---
 pkgs/by-name/pl/plasticity/package.nix | 19 +++++++++++++++++++
 1 file changed, 19 insertions(+)

diff --git a/pkgs/by-name/pl/plasticity/package.nix b/pkgs/by-name/pl/plasticity/package.nix
index 909545755f37..c062eb5a9685 100644
--- a/pkgs/by-name/pl/plasticity/package.nix
+++ b/pkgs/by-name/pl/plasticity/package.nix
@@ -96,6 +96,8 @@ stdenv.mkDerivation rec {
   ];
 
   dontUnpack = true;
+  dontAutoPatchelf = true;
+  dontStrip = true;
 
   # can't find anything on the internet about these files, no clue what they do
   autoPatchelfIgnoreMissingDeps = [
@@ -134,6 +136,23 @@ stdenv.mkDerivation rec {
 
     rm "$out/lib/Plasticity/libvulkan.so.1"
     ln -s -t "$out/lib/Plasticity" "${lib.getLib vulkan-loader}/lib/libvulkan.so.1"
+
+    gappsWrapperArgs+=(
+      --prefix LD_LIBRARY_PATH : "${
+        lib.makeLibraryPath [
+          libglvnd
+          (lib.getLib stdenv.cc.cc)
+        ]
+      }:$out/lib/Plasticity/resources/app.asar.unpacked/.webpack/renderer"
+    )
+  '';
+
+  postFixup = ''
+    # pk.node appears to verify its own on-disk integrity at startup; modifying
+    # it with patchelf causes the renderer to crash with SIGSEGV (exit code 139).
+    mv "$out/lib/Plasticity/resources/app.asar.unpacked/.webpack/renderer/pk.node" "$TMPDIR/pk.node"
+    autoPatchelf -- "$out"
+    mv "$TMPDIR/pk.node" "$out/lib/Plasticity/resources/app.asar.unpacked/.webpack/renderer/pk.node"
   '';
 
   meta = {
