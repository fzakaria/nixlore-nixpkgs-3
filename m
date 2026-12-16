From: "Otavio Salvador" <otavio@ossystems.tech>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] buildFHSEnv: add the gcc installation of gcc wrappers
Date: Wed, 16 Dec 2026 17:08:47 +0000
Message-ID: <603278.patch.c8e58a52ea4f@nixpkgs.nixlore.dev>
In-Reply-To: <603278@nixpkgs.nixlore.dev>
References: <603278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603278/commits/c8e58a52ea4f85d008562a21009ce6bea354d981
X-GitHub-Login: otavio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 .../special/fhs-environments.section.md       | 23 +++++++++
 .../build-fhsenv-bubblewrap/buildFHSEnv.nix   | 21 +++++++-
 pkgs/test/buildFHSEnv/default.nix             | 48 +++++++++++++++++++
 3 files changed, 90 insertions(+), 2 deletions(-)

diff --git a/doc/build-helpers/special/fhs-environments.section.md b/doc/build-helpers/special/fhs-environments.section.md
index cb767458e6ba..b17bb906a6ef 100644
--- a/doc/build-helpers/special/fhs-environments.section.md
+++ b/doc/build-helpers/special/fhs-environments.section.md
@@ -65,3 +65,26 @@ Running `nix-shell` on it would drop you into a shell inside an FHS env where th
 You can build a wrapper by running your binary in `runScript`, e.g. `./bin/start.sh`. Relative paths work as expected.
 
 Additionally, the FHS builder links all relocated gsettings-schemas (the glib setup-hook moves them to `share/gsettings-schemas/${name}/glib-2.0/schemas`) to their standard FHS location. This means you don't need to wrap binaries with `wrapGApps*` hook.
+
+To use Clang with the GCC runtime inside the sandbox, add a GCC wrapper to `targetPkgs`:
+
+```nix
+{
+  pkgs ? import <nixpkgs> { },
+}:
+
+(pkgs.buildFHSEnv {
+  name = "clang-env";
+  targetPkgs = pkgs: [
+    pkgs.gcc
+    pkgs.llvmPackages.clang-unwrapped
+    pkgs.binutils-unwrapped
+    pkgs.glibc.dev
+  ];
+}).env
+```
+
+Inside this environment, `clang -v` prints `Selected GCC installation: /usr/lib64/gcc/x86_64-unknown-linux-gnu/<version>`.
+For each GCC wrapper in `targetPkgs` or `multiPkgs`, the environment contains the GCC installation directory at `/usr/lib/gcc/<triple>/<version>` and the libstdc++ headers at `/usr/include/c++/<version>`.
+For 32-bit `multiPkgs`, the GCC installation directory is at `/usr/lib32/gcc/<triple>/<version>`.
+Clang and other compilers that find the host GCC in these paths use these files to link C and C++ programs.
diff --git a/pkgs/build-support/build-fhsenv-bubblewrap/buildFHSEnv.nix b/pkgs/build-support/build-fhsenv-bubblewrap/buildFHSEnv.nix
index 3210f3581fa1..e55e62f1937f 100644
--- a/pkgs/build-support/build-fhsenv-bubblewrap/buildFHSEnv.nix
+++ b/pkgs/build-support/build-fhsenv-bubblewrap/buildFHSEnv.nix
@@ -89,6 +89,22 @@ let
     gcc.cc.lib
   ];
 
+  isGccWrapper = p: lib.isDerivation p && p.isGNU or false && lib.isDerivation (p.cc or null);
+
+  mkGccInstallation =
+    wrapper:
+    runCommandLocal "${wrapper.cc.name}-fhsenv-gcc-installation" { } ''
+      mkdir -p $out/lib $out/include
+      if [ -d ${wrapper.cc}/lib/gcc ]; then
+        ln -s ${wrapper.cc}/lib/gcc $out/lib/gcc
+      fi
+      if [ -d ${wrapper.cc}/include/c++ ]; then
+        ln -s ${wrapper.cc}/include/c++ $out/include/c++
+      fi
+    '';
+
+  gccInstallations = paths: map mkGccInstallation (lib.filter isGccWrapper paths);
+
   ldconfig = writeShellScriptBin "ldconfig" ''
     # due to a glibc bug, 64-bit ldconfig complains about patchelf'd 32-bit libraries, so we use 32-bit ldconfig when we have them
     exec ${
@@ -189,7 +205,8 @@ let
         ensureGsettingsSchemasIsDirectory
       ]
       ++ baseTargetPaths
-      ++ targetPaths;
+      ++ targetPaths
+      ++ gccInstallations targetPaths;
     in
     pickOutputs basePaths [
       "out"
@@ -199,7 +216,7 @@ let
 
   paths32 = lib.optionals isMultiBuild (
     let
-      basePaths = baseMultiPaths ++ multiPaths;
+      basePaths = baseMultiPaths ++ multiPaths ++ gccInstallations multiPaths;
     in
     pickOutputs basePaths [
       "out"
diff --git a/pkgs/test/buildFHSEnv/default.nix b/pkgs/test/buildFHSEnv/default.nix
index 4637b8ea2a22..a34768dacd68 100644
--- a/pkgs/test/buildFHSEnv/default.nix
+++ b/pkgs/test/buildFHSEnv/default.nix
@@ -7,6 +7,7 @@
   dpkg,
   glibc,
   callPackage,
+  writeShellScript,
 }:
 
 let
@@ -96,4 +97,51 @@ in
         p.zlib
         p.icu72
       ]);
+
+  clang-gcc-installation =
+    let
+      checkMulti = stdenv.hostPlatform.system == "x86_64-linux";
+      gccVersion = stdenv.cc.cc.version;
+      dynamicLinker = "/lib/${baseNameOf stdenv.cc.bintools.dynamicLinker}";
+      fhsEnv = buildFHSEnv {
+        name = "clang-gcc-installation-FHS-env";
+        targetPkgs = p: [
+          p.llvmPackages.clang-unwrapped
+          p.binutils-unwrapped
+          p.glibc.dev
+        ];
+        multiPkgs = p: [ p.gcc ];
+        multiArch = checkMulti;
+        runScript = writeShellScript "check-clang-gcc-installation" ''
+          set -euo pipefail
+          cd "$(mktemp -d)"
+
+          clang -v 2>&1 | tee clang-v.log
+          grep -E "^Selected GCC installation: /usr/lib(64)?/gcc/${stdenv.hostPlatform.config}/${gccVersion}$" clang-v.log
+
+          printf 'int main(void) { return 0; }\n' > main.c
+          clang --rtlib=libgcc main.c -o main-c
+          ${dynamicLinker} ./main-c
+
+          printf '#include <string>\n#include <vector>\nint main() { std::vector<std::string> v{"a"}; return v.size() - 1; }\n' > main.cc
+          clang++ --rtlib=libgcc main.cc -o main-cc
+          ${dynamicLinker} ./main-cc
+
+          ${lib.optionalString checkMulti ''
+            clang --target=i686-unknown-linux-gnu -v 2>&1 | tee clang-v-32.log
+            grep -E "^Selected GCC installation: /usr/lib32/gcc/i686-unknown-linux-gnu/${gccVersion}$" clang-v-32.log
+            clang --target=i686-unknown-linux-gnu --rtlib=libgcc main.c -o main-c-32
+            /lib/ld-linux.so.2 ./main-c-32
+          ''}
+        '';
+      };
+    in
+    runCommand "FHS-clang-gcc-installation-test"
+      {
+        meta.platforms = lib.platforms.linux;
+      }
+      ''
+        ${fhsEnv}/bin/${fhsEnv.name}
+        touch $out
+      '';
 }
