From: "Angel J" <78835633+iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pkgsMusl, pkgsStatic: preserve compiler and linker selection on Linux
Date: Sun, 20 Dec 2026 00:58:59 +0000
Message-ID: <604876.patch.57f551893b34@nixpkgs.nixlore.dev>
In-Reply-To: <604876@nixpkgs.nixlore.dev>
References: <604876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604876/commits/57f551893b34f175d013c1a9e47816862ce0e2c6
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Switching to musl discarded the selected toolchain, silently
falling back to GCC even when LLVM was explicitly requested.

Preserve the compiler and linker selection while keeping the
native GCC bootstrap for the default toolchain.

Assisted-by: Codex (GPT-6.3-Astra)
---
 doc/release-notes/rl-2705.section.md |  3 ++
 pkgs/test/top-level/default.nix      | 47 ++++++++++++++++++++++++++++
 pkgs/top-level/stage.nix             | 32 ++++++++++++++++---
 pkgs/top-level/variants.nix          | 11 ++++---
 4 files changed, 83 insertions(+), 10 deletions(-)

diff --git a/doc/release-notes/rl-2705.section.md b/doc/release-notes/rl-2705.section.md
index f15fe0add983..42b1fb6661e4 100644
--- a/doc/release-notes/rl-2705.section.md
+++ b/doc/release-notes/rl-2705.section.md
@@ -48,6 +48,9 @@
 - `buildDartApplication` and `buildFlutterApplication` now enable `strictDeps` and `structuredAttrs` by default.
   The `extraWrapProgramArgs` argument now expects a list rather than a string.
 
+- On Linux, `pkgsMusl` and `pkgsStatic` now respect the selected compiler and linker.
+  Builds that previously fell back to GCC and BFD may fail if the requested toolchain is unsupported.
+
 - `hpx` has been updated from 1.11.0 to 2.0.0. C++20 is now required, `tag_invoke` customization has been removed, and HPX's senders/receivers implementation has been replaced by [stdexec](https://github.com/NVIDIA/stdexec). See the [upstream release notes](https://docs.hpx.dev/latest/html/releases/whats_new_2_0_0.html).
 
 - `egglog` has been updated from 0.4.0 to 3.0.0, with breaking language changes. See the [upstream changelog](https://github.com/egraphs-good/egglog/blob/v3.0.0/CHANGELOG.md).
diff --git a/pkgs/test/top-level/default.nix b/pkgs/test/top-level/default.nix
index cba4ad12a364..0b777184a0ec 100644
--- a/pkgs/test/top-level/default.nix
+++ b/pkgs/test/top-level/default.nix
@@ -27,6 +27,13 @@ lib.recurseIntoAttrs {
             system = "x86_64-linux";
           };
         }
+        # Extra platform attributes must not force cross-compilation.
+        {
+          localSystem = {
+            system = "x86_64-linux";
+            extraMetadata = true;
+          };
+        }
         # Vendor and ABI inferred from system double.
         {
           localSystem = {
@@ -63,6 +70,46 @@ lib.recurseIntoAttrs {
     in
     assert lib.all (p: p.stdenv.buildPlatform == p.stdenv.hostPlatform) pkgsLocal;
     assert lib.all (p: p.stdenv.buildPlatform != p.stdenv.hostPlatform) pkgsCross;
+    assert lib.all (
+      p:
+      p.pkgsMusl.stdenv.hostPlatform.isMusl
+      && p.pkgsMusl.stdenv.hostPlatform == p.pkgsMusl.stdenv.buildPlatform
+    ) pkgsLocal;
+    pkgs.emptyFile;
+
+  muslPreservesToolchain =
+    let
+      local = nixpkgsFun {
+        localSystem = {
+          system = "x86_64-linux";
+          useLLVM = true;
+        };
+      };
+      toolchain = {
+        useLLVM = true;
+        linker = "bfd";
+      };
+      cross = nixpkgsFun {
+        localSystem.system = "x86_64-linux";
+        crossSystem = toolchain // {
+          system = "aarch64-linux";
+        };
+      };
+      expected =
+        isStatic:
+        cross.lib.systems.elaborate (
+          toolchain
+          // {
+            config = "aarch64-unknown-linux-musl";
+            inherit isStatic;
+          }
+        );
+    in
+    assert local.pkgsMusl.stdenv.cc.isClang;
+    assert cross.pkgsMusl.stdenv.cc.isClang;
+    assert cross.pkgsStatic.stdenv.cc.isClang;
+    assert lib.systems.equals cross.pkgsMusl.stdenv.hostPlatform (expected false);
+    assert lib.systems.equals cross.pkgsStatic.stdenv.hostPlatform (expected true);
     pkgs.emptyFile;
 
   # appendOverlays must preserve splicing so that cross-compilation
diff --git a/pkgs/top-level/stage.nix b/pkgs/top-level/stage.nix
index e42a77c8a111..33bf3cc87ff2 100644
--- a/pkgs/top-level/stage.nix
+++ b/pkgs/top-level/stage.nix
@@ -170,6 +170,7 @@ let
         inherit
           lib
           nixpkgsFun
+          musl
           stdenv
           overlays
           ;
@@ -295,14 +296,13 @@ let
         )
       ]
       ++ overlays;
-      crossSystem = {
+      crossSystem = lib.optionalAttrs stdenv.hostPlatform.isLinux musl.toolchain // {
         isStatic = true;
-        config = lib.systems.parse.tripleFromSystem (
+        config =
           if stdenv.hostPlatform.isLinux then
-            lib.systems.parse.mkMuslSystem stdenv.hostPlatform.parsed
+            musl.system.config
           else
-            stdenv.hostPlatform.parsed
-        );
+            lib.systems.parse.tripleFromSystem stdenv.hostPlatform.parsed;
         gcc =
           lib.optionalAttrs (stdenv.hostPlatform.system == "powerpc64-linux") { abi = "elfv2"; }
           // stdenv.hostPlatform.gcc or { };
@@ -310,6 +310,28 @@ let
     };
   };
 
+  musl =
+    let
+      inherit (stdenv) hostPlatform;
+      keepToolchain = hostPlatform.isGnu || hostPlatform.isMusl;
+      compilers = lib.filter (name: hostPlatform.${name} or false) [
+        "useLLVM"
+        "useZig"
+        "useArocc"
+        "useGccNG"
+      ];
+    in
+    {
+      system.config = lib.systems.parse.tripleFromSystem (
+        lib.systems.parse.mkMuslSystem hostPlatform.parsed
+      );
+
+      # The native Linux bootstrap uses GCC and BFD.
+      toolchain = lib.optionalAttrs (
+        keepToolchain && (compilers != [ ] || hostPlatform.linker != "bfd")
+      ) (lib.getAttrs ([ "linker" ] ++ compilers) hostPlatform);
+    };
+
   # Replaces the attributes in config.attrPathsDisallowedForInternalUse with aborts.
   # Not warnings because those wouldn't give a backtrace, which is important for debugging
   # Not throws because those would be ignored by nix-env, which is what CI uses to evaluate everything
diff --git a/pkgs/top-level/variants.nix b/pkgs/top-level/variants.nix
index 0e0476285e93..a704fbd2db3d 100644
--- a/pkgs/top-level/variants.nix
+++ b/pkgs/top-level/variants.nix
@@ -9,6 +9,7 @@
   lib,
   stdenv,
   nixpkgsFun,
+  musl,
   overlays,
 }:
 self: super: {
@@ -65,6 +66,9 @@ self: super: {
   # supported. 32-bit is also not supported, except for x86.
   pkgsMusl =
     if stdenv.hostPlatform.isLinux && (stdenv.buildPlatform.is64bit || stdenv.buildPlatform.isx86) then
+      let
+        native = stdenv.hostPlatform == stdenv.buildPlatform;
+      in
       nixpkgsFun {
         overlays = [
           (self': super': {
@@ -72,11 +76,8 @@ self: super: {
           })
         ]
         ++ overlays;
-        ${if stdenv.hostPlatform == stdenv.buildPlatform then "localSystem" else "crossSystem"} = {
-          config = lib.systems.parse.tripleFromSystem (
-            lib.systems.parse.mkMuslSystem stdenv.hostPlatform.parsed
-          );
-        };
+        ${if native then "localSystem" else null} = musl.system;
+        crossSystem = if native && musl.toolchain == { } then null else musl.system // musl.toolchain;
       }
     else
       throw "Musl libc only supports 64-bit Linux systems, and i686-linux.";
