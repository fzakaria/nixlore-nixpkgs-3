From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] alive2: 21.0 -> 23.0
Date: Mon, 28 Dec 2026 09:08:44 +0000
Message-ID: <608292.c8145251893@nixpkgs.nixlore.dev>
In-Reply-To: <608292@nixpkgs.nixlore.dev>
References: <608292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608292#issuecomment-8145251893
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261228090844.Dnh9t80flVVQ4yM5sm7av3It0euJ1jg1B8B0lxzcii4@z>

## :white_check_mark: `npb` result for [#608292](https://github.com/NixOS/nixpkgs/pull/608292)

Logs: https://github.com/phanirithvij/nixpkgs-review-gha/actions/runs/52259644606/attempts/1

#### [`npb`](https://github.com/samestep/npb/tree/v1.3.1) · 9a67877fc8176d02307e71eaec64319dd34efc28 → 9a67877fc8176d02307e71eaec64319dd34efc28\* (`aarch64-linux`, `x86_64-linux`)

Expand this for more info

To reproduce this, run:
```sh
npb -s aarch64-linux -s x86_64-linux --base 9a67877fc8176d02307e71eaec64319dd34efc28 --head 9a67877fc8176d02307e71eaec64319dd34efc28 --patch /dev/stdin <<'PATCH'
diff --git a/pkgs/by-name/al/alive2/package.nix b/pkgs/by-name/al/alive2/package.nix
index 907b2201746cfacebdd04d1f03380bf43ad296f7..4095b8db06eb9ca17c5e72e5424e2c92f8bc7983 100644
--- a/pkgs/by-name/al/alive2/package.nix
+++ b/pkgs/by-name/al/alive2/package.nix
@@ -1,20 +1,33 @@
 {
   lib,
-  clangStdenv,
+  llvmPackages_21,
   fetchFromGitHub,
   re2c,
   z3,
   hiredis,
-  llvm,
   cmake,
   ninja,
+  perl,
+  python3,
   nix-update-script,
 }:
-
-clangStdenv.mkDerivation (finalAttrs: {
+let
+  # pin to llvm_21 as alive2 v21 fails tests on llvm >= 22
+  # unpin when updating to a release matching default llvmPackages
+  # when bumping to an unstable commit before the next release:
+  # - for llvm 22: rev 0dc2be5f passes all checks unpatched
+  # - for llvm 23: rev a68009c9 passes all checks with following patches applied:
+  #   - c5619c8a (null splat value conversion fix)
+  #   - the ParamAttrs::NoFree part of 168974ae (omit NoFreeObj as it was added in llvm 24)
+  llvmPackages = llvmPackages_21;
+in
+llvmPackages.stdenv.mkDerivation (finalAttrs: {
   pname = "alive2";
   version = "21.0";
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   src = fetchFromGitHub {
     owner = "AliveToolkit";
     repo = "alive2";
@@ -27,12 +40,12 @@ clangStdenv.mkDerivation (finalAttrs: {
     ninja
     re2c
   ];
+
   buildInputs = [
     z3
     hiredis
-    llvm
+    llvmPackages.llvm
   ];
-  strictDeps = true;
 
   cmakeFlags = [
     (lib.cmakeFeature "BUILD_TV" "1")
@@ -42,24 +55,40 @@ clangStdenv.mkDerivation (finalAttrs: {
     substituteInPlace CMakeLists.txt \
       --replace-fail '-Werror' "" \
       --replace-fail 'find_package(Git REQUIRED)' ""
+    substituteInPlace scripts/alivecc.in \
+      --replace-fail '@LLVM_BINARY_DIR@/bin/clang' '${lib.getExe' llvmPackages.stdenv.cc "clang"}'
+    substituteInPlace scripts/opt-alive.sh.in \
+      --replace-fail '@LLVM_BINARY_DIR@/bin/opt' '${lib.getExe' llvmPackages.llvm "opt"}'
   '';
 
   env = {
     ALIVE2_HOME = "$PWD";
-    LLVM2_HOME = "${llvm}";
+    LLVM2_HOME = "${llvmPackages.llvm}";
     LLVM2_BUILD = "$LLVM2_HOME/build";
   };
 
+  preConfigure = ''
+    appendToVar cmakeFlags "-DTEST_NTHREADS=$NIX_BUILD_CORES"
+  '';
+
   preBuild = ''
     mkdir -p build
   '';
 
+  doCheck = true;
+  checkTarget = "check";
+  nativeCheckInputs = [
+    perl
+    python3
+  ];
+  preCheck = ''
+    patchShebangs opt-alive-test.sh alivecc alive++
+  '';
+
   installPhase = ''
     runHook preInstall
     mkdir -p $out/bin
-    cp alive $out/bin/
-    cp alive-jobserver $out/bin/
-    cp alive-tv $out/bin/
+    cp alive alive-jobserver alive-tv $out/bin/
     rm -rf $out/bin/CMakeFiles $out/bin/*.o
     runHook postInstall
   '';
@@ -71,8 +100,8 @@ clangStdenv.mkDerivation (finalAttrs: {
     homepage = "https://github.com/AliveToolkit/alive2";
     license = lib.licenses.mit;
     platforms = lib.platforms.all;
+    mainProgram = "alive";
     maintainers = with lib.maintainers; [ shogo ];
     teams = [ lib.teams.ngi ];
-    mainProgram = "alive";
   };
 })
PATCH
```
- ✅ = successfully built
- ❌ = failed to build
- 🚫 = dependency failed to build
- ❔ = couldn't try to build
- ⏩ = failed to evaluate
- ➖ = doesn't exist

---
### `aarch64-linux`

❌ → ✅ · 1 package
- `alive2`

---

---
### `x86_64-linux`

❌ → ✅ · 1 package
- `alive2`
