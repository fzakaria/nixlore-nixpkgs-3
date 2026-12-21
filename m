From: "Angel J" <78835633+iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] t3code: fix native module loading on Linux
Date: Mon, 21 Dec 2026 13:19:31 +0000
Message-ID: <605531.patch.2a736123aab4@nixpkgs.nixlore.dev>
In-Reply-To: <605531@nixpkgs.nixlore.dev>
References: <605531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605531/commits/2a736123aab401bf06f1be81d26c24935b8a075e
X-GitHub-Login: NikoPit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Codex (GPT-6-Astra)
Assisted-by: Codex (GPT-6.2-Astra)
Assisted-by: Codex (GPT-6.3-Astra)
---
 pkgs/by-name/t3/t3code/unwrapped.nix | 51 ++++++++++++++++++++--------
 1 file changed, 36 insertions(+), 15 deletions(-)

diff --git a/pkgs/by-name/t3/t3code/unwrapped.nix b/pkgs/by-name/t3/t3code/unwrapped.nix
index aafb327ae458..600185e3bc66 100644
--- a/pkgs/by-name/t3/t3code/unwrapped.nix
+++ b/pkgs/by-name/t3/t3code/unwrapped.nix
@@ -1,4 +1,5 @@
 {
+  autoPatchelfHook,
   cctools,
   copyDesktopItems,
   electron_44,
@@ -8,12 +9,14 @@
   lib,
   libicns,
   libsecret,
+  libxkbcommon,
   makeBinaryWrapper,
   makeDesktopItem,
   nix-update-script,
   nodejs_26,
   pkg-config,
   stdenv,
+  vulkan-loader,
   writeDarwinBundle,
   xcbuild,
   fetchPnpmDeps,
@@ -61,6 +64,7 @@ stdenv.mkDerivation (
       pnpm
     ]
     ++ lib.optionals stdenv.hostPlatform.isLinux [
+      autoPatchelfHook
       copyDesktopItems
       pkg-config
     ]
@@ -71,7 +75,12 @@ stdenv.mkDerivation (
       xcbuild
     ];
 
-    buildInputs = lib.optionals stdenv.hostPlatform.isLinux [ libsecret ];
+    buildInputs = lib.optionals stdenv.hostPlatform.isLinux [
+      libsecret
+      libxkbcommon
+      stdenv.cc.cc.lib
+      vulkan-loader
+    ];
 
     pnpmWorkspaces = [
       # `...` suffix is used to also include other workspace packages that are
@@ -117,15 +126,11 @@ stdenv.mkDerivation (
 
     pnpmBuildScript = "build:desktop";
 
-    # Many dependencies vendors many prebuilt native artifacts for non-host
-    # platforms, and some of those binaries are statically linked. Let fixup
-    # handle wrappers, shebangs, and stripping, but skip patchelf on the
-    # vendored tree.
-    dontPatchELF = true;
-    # The tmpdir audit hook also shells out to patchelf while scanning every
-    # vendored ELF for leaked build paths. That produces spurious warnings on
-    # some dependencies' static foreign-platform binaries.
-    noAuditTmpdir = true;
+    # Some npm packages ship musl and glibc binaries together.
+    autoPatchelfIgnoreMissingDeps = [ "libc.musl-*.so.*" ];
+
+    # Speech backends load sibling libraries relative to their own directory.
+    autoPatchelfFlags = [ "--preserve-origin" ];
 
     installPhase = ''
       runHook preInstall
@@ -197,11 +202,27 @@ stdenv.mkDerivation (
       done
     '';
 
-    postFixup = lib.optionalString stdenv.hostPlatform.isLinux ''
-      # Electron's Node runtime does not provide libstdc++ for the bundled node-pty prebuild
-      for module in "$out"/libexec/t3code/node_modules/.pnpm/node-pty@*/node_modules/node-pty/prebuilds/linux-${nodeArch}/pty.node; do
-        patchelf --add-rpath ${lib.makeLibraryPath [ stdenv.cc.cc.lib ]} "$module"
-      done
+    preFixup = lib.optionalString stdenv.hostPlatform.isLinux ''
+      # Load Vulkan with Koffi so Read Aloud's downloaded plugin can find it.
+      patchelf --add-needed libvulkan.so.1 \
+        "$out/libexec/t3code/node_modules/.pnpm/node_modules/@koromix/koffi-linux-${nodeArch}/linux_${nodeArch}/koffi.node"
+    '';
+
+    doInstallCheck = stdenv.hostPlatform.isLinux && stdenv.buildPlatform.canExecute stdenv.hostPlatform;
+    installCheckPhase = ''
+      runHook preInstallCheck
+
+      # Electron can expose missing C++ dependencies that standalone Node masks.
+      cd "$out/libexec/t3code/apps/server"
+      ELECTRON_RUN_AS_NODE=1 ${lib.getExe electron} --input-type=module -e '
+        import "onnxruntime-node";
+        import { getAvailableBackends } from "transcribe-cpp";
+        if (!getAvailableBackends().some(backend => backend.kind === "cpu")) {
+          throw new Error("Native speech CPU backend is unavailable");
+        }
+      '
+
+      runHook postInstallCheck
     '';
 
     desktopItems = [
