From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] alive2: 21.0 -> 23.0
Date: Mon, 28 Dec 2026 09:49:20 +0000
Message-ID: <608292.c8146290936@nixpkgs.nixlore.dev>
In-Reply-To: <608292@nixpkgs.nixlore.dev>
References: <608292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608292#issuecomment-8146290936
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `npb` result for [#608292](https://github.com/NixOS/nixpkgs/pull/608292)

Logs: https://github.com/phanirithvij/nixpkgs-review-gha/actions/runs/52265148093/attempts/1

#### [`npb`](https://github.com/samestep/npb/tree/v1.3.1) · e73a6a5050e659d2ff6a632cd2bb218002e508a3 → e73a6a5050e659d2ff6a632cd2bb218002e508a3\* (`aarch64-linux`, `x86_64-linux`)

Expand this for more info

To reproduce this, run:
```sh
npb -s aarch64-linux -s x86_64-linux --base e73a6a5050e659d2ff6a632cd2bb218002e508a3 --head e73a6a5050e659d2ff6a632cd2bb218002e508a3 --patch /dev/stdin <<'PATCH'
diff --git a/pkgs/by-name/al/alive2/package.nix b/pkgs/by-name/al/alive2/package.nix
index 907b2201746cfacebdd04d1f03380bf43ad296f7..5a932db89f5688dd5631b3b0639897c66725a090 100644
--- a/pkgs/by-name/al/alive2/package.nix
+++ b/pkgs/by-name/al/alive2/package.nix
@@ -1,38 +1,54 @@
 {
   lib,
-  clangStdenv,
+  llvmPackages,
   fetchFromGitHub,
+  fetchpatch,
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
+llvmPackages.stdenv.mkDerivation (finalAttrs: {
   pname = "alive2";
-  version = "21.0";
+  version = "23.0";
+
+  strictDeps = true;
+  __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "AliveToolkit";
     repo = "alive2";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-LL6/Epn6iHQJGKb8PX+U6zvXK/WTlvOIJPr6JuGRsSU=";
+    hash = "sha256-Aaktd78j9lwcme8HS6+Ex1vL9++V71q2vt1hYMVMsCI=";
   };
 
+  patches = [
+    # Fix value conversion of null splat vectors on LLVM 23
+    (fetchpatch {
+      url = "https://github.com/AliveToolkit/alive2/commit/c5619c8a99b3cb9d4adb656e067297ecd8afd3f4.patch";
+      hash = "sha256-SslwA3PF+FkmroupJMI/gaUqchHOXb6o0TQszav+7WY=";
+    })
+    # Support LLVM Attribute::NoFree for LLVM 23 tests. Kept as a local patch
+    # instead of fetchpatch because upstream's commit (168974ae) also adds
+    # Attribute::NoFreeObj, which does not exist until LLVM 24.
+    ./support-nofree.patch
+  ];
+
   nativeBuildInputs = [
     cmake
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
@@ -42,24 +58,40 @@ clangStdenv.mkDerivation (finalAttrs: {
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
@@ -71,8 +103,8 @@ clangStdenv.mkDerivation (finalAttrs: {
     homepage = "https://github.com/AliveToolkit/alive2";
     license = lib.licenses.mit;
     platforms = lib.platforms.all;
+    mainProgram = "alive";
     maintainers = with lib.maintainers; [ shogo ];
     teams = [ lib.teams.ngi ];
-    mainProgram = "alive";
   };
 })
diff --git a/pkgs/by-name/al/alive2/support-nofree.patch b/pkgs/by-name/al/alive2/support-nofree.patch
new file mode 100644
index 0000000000000000000000000000000000000000..fff9d52f202a2947c962f09dc0c7fc3d276b5911
--- /dev/null
+++ b/pkgs/by-name/al/alive2/support-nofree.patch
@@ -0,0 +1,40 @@
+diff --git a/ir/attrs.cpp b/ir/attrs.cpp
+index 92d26456e..7735ea27c 100644
+--- a/ir/attrs.cpp
++++ b/ir/attrs.cpp
+@@ -63,6 +63,8 @@ ostream& operator<<(ostream &os, const ParamAttrs &attr) {
+   }
+   if (attr.has(ParamAttrs::Writable))
+     os << "writable ";
++  if (attr.has(ParamAttrs::NoFree))
++    os << "nofree ";
+   if (!attr.initializes.empty()) {
+     os << "initializes(";
+     bool first = true;
+diff --git a/ir/attrs.h b/ir/attrs.h
+index 9ba88e959..a992cfcb1 100644
+--- a/ir/attrs.h
++++ b/ir/attrs.h
+@@ -71,6 +71,7 @@ class ParamAttrs final {
+                    ZeroExt = 1<<13, SignExt = 1<<14, InReg = 1<<15,
+                    NoFPClass = 1<<16, DeadOnUnwind = 1<<17,
+                    Writable = 1<<18, DeadOnReturn = 1<<19,
++                   NoFree = 1<<20,
+                    IsArg = 1<<31 // used internally to make values as arguments
+                   };
+ 
+diff --git a/llvm_util/llvm2alive.cpp b/llvm_util/llvm2alive.cpp
+index cdec19fca..8aa75aa82 100644
+--- a/llvm_util/llvm2alive.cpp
++++ b/llvm_util/llvm2alive.cpp
+@@ -1696,6 +1696,10 @@ class llvm2alive_ : public llvm::InstVisitor<llvm2alive_, unique_ptr<Instr>> {
+         ranges::sort(attrs.initializes);
+         break;
+ 
++      case llvm::Attribute::NoFree:
++        attrs.set(ParamAttrs::NoFree);
++        break;
++
+       default:
+         // If it is call site, it should be added at approximation list
+         if (!is_callsite)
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
