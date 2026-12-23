From: "syhner" <71605633+syhner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] blood: add aarch64-darwin support
Date: Wed, 23 Dec 2026 07:41:02 +0000
Message-ID: <606308.patch.0ea6af92c8e6@nixpkgs.nixlore.dev>
In-Reply-To: <606308@nixpkgs.nixlore.dev>
References: <606308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606308/commits/0ea6af92c8e6c4ab4a56220e27e789ff4dd3ef37
X-GitHub-Login: syhner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: T3 Code (Opus 5.6, Astra 6.3, Gemini 4 Neon)
---
 pkgs/by-name/bl/blood/package.nix | 98 +++++++++++++++++++++++++++----
 pkgs/by-name/bl/blood/update.sh   |  1 +
 2 files changed, 86 insertions(+), 13 deletions(-)

diff --git a/pkgs/by-name/bl/blood/package.nix b/pkgs/by-name/bl/blood/package.nix
index 3c84165eaa19..7b84517d6322 100644
--- a/pkgs/by-name/bl/blood/package.nix
+++ b/pkgs/by-name/bl/blood/package.nix
@@ -5,6 +5,9 @@
   fetchFromGitHub,
   makeBinaryWrapper,
   patchelf,
+  cctools,
+  darwin,
+  apple-sdk_15,
   llvmPackages,
   versionCheckHook,
 }:
@@ -25,6 +28,11 @@ let
       cpu = "generic";
       hash = "sha256-JI0XnE1CwjigWrhQi13iye4yeCKQUyJ06AVjk+RtHpA=";
     };
+    aarch64-darwin = {
+      host = "macos-arm64";
+      cpu = "apple-m1";
+      hash = "sha256-fLtV2uWdciTi0fscaiBKTTYBBcJY96ig5GNjfO2SISg=";
+    };
   };
 
   seedInfo =
@@ -36,12 +44,38 @@ let
     inherit (seedInfo) hash;
   };
 
-  # Blood compiles through Clang and links with lld. The nixpkgs Clang
-  # wrapper lets the linker find libc and the CRT objects.
+  # Blood targets macOS 15 by default. Use matching headers and libraries
+  # for native dependencies when the build environment doesn't supply an SDK.
+  runtimeClang =
+    if stdenv.hostPlatform.isDarwin then
+      llvmPackages.clang.override {
+        apple-sdk = apple-sdk_15;
+        bintools = llvmPackages.clang.bintools.override { apple-sdk = apple-sdk_15; };
+      }
+    else
+      llvmPackages.clang;
+
+  # Blood compiles through Clang and links with lld on Linux, Apple's
+  # linker on macOS, and wasm-ld (from lld) for WebAssembly. The nixpkgs
+  # Clang wrapper lets the linker find libc and the CRT objects.
   toolchainPath = lib.makeBinPath [
-    llvmPackages.clang
+    runtimeClang
     llvmPackages.lld
   ];
+
+  darwinBintools = runtimeClang.bintools.bintools;
+
+  stripBinary =
+    binary:
+    if stdenv.hostPlatform.isDarwin then
+      ''
+        $STRIP -x ${binary}
+        codesign --force --sign - ${binary}
+      ''
+    else
+      ''
+        $STRIP --strip-all ${binary}
+      '';
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "blood";
@@ -59,20 +93,48 @@ stdenv.mkDerivation (finalAttrs: {
 
   nativeBuildInputs = [
     makeBinaryWrapper
-    patchelf
     llvmPackages.clang
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isLinux [
     llvmPackages.lld
+    patchelf
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    darwin.sigtool
   ];
 
   dontConfigure = true;
 
+  # Avoid /usr/bin/{xcrun,libtool,ld,dsymutil} and /usr/bin/clang for cdylib so
+  # Darwin builds work inside the Nix sandbox and without Xcode Command Line
+  # Tools. Non-LTO hot-reload dylibs keep /usr/bin/clang because ld64 and
+  # ld64.lld reject Mach-O TLS relocations against `-undefined dynamic_lookup`
+  # (only Apple's ld_prime accepts them).
+  postPatch = lib.optionalString stdenv.hostPlatform.isDarwin ''
+    substituteInPlace compiler/emit/std_archive/build.blood \
+      --replace-fail 'blood.drive_core.apple_xcrun_find("libtool", "/usr/bin/libtool")' \
+        '"${lib.getExe' cctools.libtool "libtool"}"'
+    substituteInPlace compiler/drive_core/toolchain/link_apple.blood \
+      --replace-fail 'apple_xcrun_find("libtool", "/usr/bin/libtool")' \
+        '"${lib.getExe' cctools.libtool "libtool"}"' \
+      --replace-fail 'apple_xcrun_find("ld", "/usr/bin/ld")' \
+        '"${lib.getExe' darwinBintools "ld"}"' \
+      --replace-fail 'find_host_tool("dsymutil", ToolKind.Plain)' \
+        'Option<str>.Some("${lib.getExe' darwinBintools "dsymutil"}")'
+    substituteInPlace compiler/drive_core/toolchain/link_toolchain.blood \
+      --replace-fail 'if link_is_shared(kind) && target.obj_format() is compiler.ObjFormat.MachO {' \
+        'if kind is LinkKind.Dylib && target.obj_format() is compiler.ObjFormat.MachO {'
+  '';
+
   # `blood` hashes its own executable, and std-store is sealed against
-  # that exact image, so the binary is stripped before sealing and must
-  # not change afterwards.
+  # that exact image, so the binary is stripped (and ad-hoc signed on
+  # Darwin) before sealing and must not change afterwards.
   dontStrip = true;
   dontPatchELF = true;
 
-  # Mirrors tools/build-linux-compiler-release.sh with ThinLTO, without PGO.
+  # Mirrors upstream's release builds (tools/build-linux-compiler-release.sh
+  # and the macos job in .github/workflows/compiler-release.yml) with
+  # ThinLTO, without PGO.
   buildPhase = ''
     runHook preBuild
 
@@ -87,14 +149,18 @@ stdenv.mkDerivation (finalAttrs: {
 
     mkdir -p $TMPDIR/seed
     tar -xzf ${seed} -C $TMPDIR/seed
-    patchelf --set-interpreter "$(cat $NIX_CC/nix-support/dynamic-linker)" $TMPDIR/seed/blood
+    ${lib.optionalString stdenv.hostPlatform.isLinux ''
+      patchelf --set-interpreter "$(cat $NIX_CC/nix-support/dynamic-linker)" $TMPDIR/seed/blood
+    ''}
 
     mkdir -p stage
     sh tools/stage-bootstrap-ws.sh $TMPDIR/bootstrap-ws "$PWD"
     (cd $TMPDIR/bootstrap-ws && BLOOD_LTO=thin $TMPDIR/seed/blood --db $TMPDIR/stage1-db build blood.drive.main -o "$OLDPWD/stage/blood")
-    strip --strip-all stage/blood
+    ${stripBinary "stage/blood"}
 
-    stage/blood build --std-store stage/std-store
+    # Unset stdenv's MACOSX_DEPLOYMENT_TARGET (14.0) so the sealed
+    # std-archive matches Blood's default macOS 15.0 target at runtime.
+    env -u MACOSX_DEPLOYMENT_TARGET stage/blood build --std-store stage/std-store
 
     mkdir -p $TMPDIR/bdev-src/pkg $TMPDIR/bdev-src/apps
     cp -R std $TMPDIR/bdev-src/std
@@ -102,7 +168,7 @@ stdenv.mkDerivation (finalAttrs: {
     cp -R apps/bdev $TMPDIR/bdev-src/apps/bdev
     echo 'Workspace { members: ["std", "pkg/binfmt", "pkg/tar", "apps/bdev"] }' > $TMPDIR/bdev-src/workspace.blood
     (cd $TMPDIR/bdev-src && "$OLDPWD/stage/blood" --db $TMPDIR/bdev-db build bdev.main -o "$OLDPWD/stage/blood-dev")
-    strip --strip-all stage/blood-dev
+    ${stripBinary "stage/blood-dev"}
 
     sh tools/stage-compiler-share.sh --stage --root "$PWD" --version ${finalAttrs.version} \
       --bdev stage/blood-dev --share-out stage/share --readme-out stage/README.md \
@@ -122,7 +188,7 @@ stdenv.mkDerivation (finalAttrs: {
 
     for prog in blood blood-dev; do
       makeWrapper $out/lib/blood/$prog $out/bin/$prog \
-        --set-default BLOOD_CC ${lib.getExe llvmPackages.clang} \
+        --set-default BLOOD_CC ${lib.getExe runtimeClang} \
         --suffix PATH : ${toolchainPath}
     done
 
@@ -132,6 +198,10 @@ stdenv.mkDerivation (finalAttrs: {
   doInstallCheck = true;
   nativeInstallCheckInputs = [ versionCheckHook ];
   versionCheckProgramArg = "--version";
+  # versionCheckHook only runs `--version`, which never opens std-store.
+  postInstallCheck = ''
+    sh tools/check-packaged-std.sh "$out/bin/blood"
+  '';
 
   passthru = {
     inherit seed;
@@ -143,7 +213,8 @@ stdenv.mkDerivation (finalAttrs: {
     longDescription = ''
       Blood is a pre-alpha systems programming language that compiles to
       native code and WebAssembly. On x86-64 Linux it needs an Intel Haswell
-      or AMD Zen CPU or newer (x86-64-v3).
+      or AMD Zen CPU or newer (x86-64-v3). On macOS, programs it builds
+      target macOS 15.0 unless MACOSX_DEPLOYMENT_TARGET is set.
     '';
     homepage = "https://github.com/anomalyco/blood";
     changelog = "https://github.com/anomalyco/blood/releases/tag/v${finalAttrs.version}";
@@ -153,6 +224,7 @@ stdenv.mkDerivation (finalAttrs: {
     maintainers = with lib.maintainers; [
       jamesward
       kubukoz
+      syhner
     ];
     platforms = lib.attrNames seeds;
   };
diff --git a/pkgs/by-name/bl/blood/update.sh b/pkgs/by-name/bl/blood/update.sh
index 63340c0179ac..4b4bdc38cbf7 100755
--- a/pkgs/by-name/bl/blood/update.sh
+++ b/pkgs/by-name/bl/blood/update.sh
@@ -26,6 +26,7 @@ sums=$(curl -fsSL "https://github.com/anomalyco/blood/releases/download/$latestT
 declare -A hosts=(
   [x86_64-linux]=linux-x86_64
   [aarch64-linux]=linux-arm64
+  [aarch64-darwin]=macos-arm64
 )
 
 for system in "${!hosts[@]}"; do
