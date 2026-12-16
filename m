From: "Otavio Salvador" <otavio@ossystems.tech>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] buildFHSEnv: add the gcc installation of gcc wrappers
Date: Wed, 16 Dec 2026 17:08:47 +0000
Message-ID: <603278.patch.3c18dce70a3c@nixpkgs.nixlore.dev>
In-Reply-To: <603278@nixpkgs.nixlore.dev>
References: <603278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603278/commits/3c18dce70a3c4cca3f95e9ec087ad692c221bc0d
X-GitHub-Login: otavio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 .../special/fhs-environments.section.md       |  4 ++
 .../build-fhsenv-bubblewrap/buildFHSEnv.nix   | 21 +++++++-
 pkgs/test/buildFHSEnv/default.nix             | 48 +++++++++++++++++++
 3 files changed, 71 insertions(+), 2 deletions(-)

diff --git a/doc/build-helpers/special/fhs-environments.section.md b/doc/build-helpers/special/fhs-environments.section.md
index cb767458e6ba..b6235386c447 100644
--- a/doc/build-helpers/special/fhs-environments.section.md
+++ b/doc/build-helpers/special/fhs-environments.section.md
@@ -33,6 +33,10 @@ Accepted arguments are:
 - `profile`
         Optional script for `/etc/profile` within the sandbox.
 
+If `targetPkgs` or `multiPkgs` contains a GCC wrapper, for example `gcc`, the environment also contains the GCC installation directory and the libstdc++ headers of that GCC.
+They are at `/usr/lib/gcc/<triple>/<version>` and `/usr/include/c++/<version>`, and for 32-bit `multiPkgs` at `/usr/lib32/gcc/<triple>/<version>`.
+Compilers that find the host GCC as on other Linux distributions, for example Clang, use these files.
+
 You can create a simple environment using a `shell.nix` like this:
 
 ```nix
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
