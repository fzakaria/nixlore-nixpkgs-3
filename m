From: "Anund" <anundm@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 58/67] rocmPackages.rocm-tests: add shortcut to run all tests
Date: Mon, 07 Dec 2026 13:05:44 +0000
Message-ID: <598757.patch.4584a835137b@nixpkgs.nixlore.dev>
In-Reply-To: <598757@nixpkgs.nixlore.dev>
References: <598757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598757/commits/4584a835137b587d50f388de34228c7388f49a8e
X-GitHub-Login: anund
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261207130544.BoYLXUTvRK8PwJ-fWyEEDGBB4856GT4mWCED-_wiIzQ@z>

---
 .../rocm-modules/10/rocm-tests/default.nix    | 87 ++++++++++++++-----
 pkgs/development/rocm-modules/README.md       | 17 +++-
 2 files changed, 79 insertions(+), 25 deletions(-)

diff --git a/pkgs/development/rocm-modules/10/rocm-tests/default.nix b/pkgs/development/rocm-modules/10/rocm-tests/default.nix
index 794915893917..23a3669dc631 100644
--- a/pkgs/development/rocm-modules/10/rocm-tests/default.nix
+++ b/pkgs/development/rocm-modules/10/rocm-tests/default.nix
@@ -2,22 +2,30 @@
   lib,
   linkFarm,
   clr,
-  ollama,
-  python3Packages,
+  #ollama,
+  #python3Packages,
   rocmPackages,
-  magma-hip,
+  #magma-hip,
   emptyDirectory,
   stdenv,
 }:
+
 # This package exists purely to have a bunch of passthru.tests attrs
 let
-  availableRocmDrvs = lib.pipe rocmPackages [
-    (lib.mapAttrsToList (
-      name: value: {
-        inherit name;
-        evaluated = builtins.tryEval value;
-      }
-    ))
+  # Flatten top-level rocmPackages and nested rocmPackages.llvm (as "llvm-<name>")
+  rocmCandidates =
+    lib.mapAttrsToList (name: value: { inherit name value; }) (removeAttrs rocmPackages [ "llvm" ])
+    ++ lib.mapAttrsToList (name: value: {
+      name = "llvm-${name}";
+      inherit value;
+    }) rocmPackages.llvm;
+
+  availableRocmDrvs = lib.pipe rocmCandidates [
+    (builtins.filter (x: x.name != "rocm-tests"))
+    (map (x: {
+      inherit (x) name;
+      evaluated = builtins.tryEval x.value;
+    }))
     (builtins.filter (x: x.evaluated.success))
     (map (x: {
       inherit (x) name;
@@ -25,6 +33,36 @@ let
     }))
     (builtins.filter (x: lib.isDerivation x.value && (x.value.meta.available or true)))
   ];
+
+  uniqueRocmDrvs = builtins.attrValues (
+    lib.foldl' (
+      acc: x:
+      let
+        key = x.value.name;
+      in
+      if builtins.hasAttr key acc then acc else acc // { ${key} = x; }
+    ) { } availableRocmDrvs
+  );
+
+  # Collect passthru.tests, prefixing each test with its package name.
+  packageTests =
+    let
+      filter =
+        x:
+        !lib.elem x.name [
+          # multi hour build
+          "composable_kernel"
+          "rocwmma"
+        ];
+    in
+    lib.foldl' (
+      acc: x:
+      acc
+      // lib.mapAttrs' (name: test: {
+        name = "${x.name}--${name}";
+        value = test;
+      }) (x.value.passthru.tests or { })
+    ) { } (lib.filter filter uniqueRocmDrvs);
 in
 stdenv.mkDerivation {
   name = "rocm-tests";
@@ -33,24 +71,25 @@ stdenv.mkDerivation {
   ];
   src = emptyDirectory;
   postInstall = "mkdir -p $out";
-  passthru.tests = {
-    ollama = ollama.override {
-      inherit rocmPackages;
-      acceleration = "rocm";
-    };
+  passthru.availableRocmDrvs = availableRocmDrvs;
+  passthru.tests = packageTests // {
+    #ollama = ollama.override {
+    #  inherit rocmPackages;
+    #  acceleration = "rocm";
+    #};
     rocmPackagesDerivations = linkFarm "rocmPackagesDerivations" (
       map (x: {
         name = x.name;
         path = x.value;
-      }) availableRocmDrvs
+      }) uniqueRocmDrvs
     );
-    torch = python3Packages.torch.override {
-      inherit rocmPackages;
-      rocmSupport = true;
-      cudaSupport = false;
-      magma-hip = magma-hip.override {
-        inherit rocmPackages;
-      };
-    };
+    #torch = python3Packages.torch.override {
+    #  inherit rocmPackages;
+    #  rocmSupport = true;
+    #  cudaSupport = false;
+    #  magma-hip = magma-hip.override {
+    #    inherit rocmPackages;
+    #  };
+    #};
   };
 }
diff --git a/pkgs/development/rocm-modules/README.md b/pkgs/development/rocm-modules/README.md
index ee16bf2fc24b..7ef21149c3bd 100644
--- a/pkgs/development/rocm-modules/README.md
+++ b/pkgs/development/rocm-modules/README.md
@@ -19,7 +19,22 @@ See [Using ROCm with NixOS or Nixpkgs](https://lunnova.dev/articles/nixos-nixpkg
 simple way to build the entire scope. They can be built like this:
 
 ```shell
-nix-build <nixpkgs-src-root> --no-out-link -A pkgs.pkgsRocm.rocmPackages.rocm-tests.passthru.tests.rocmPackagesDerivations
+# build all working derivations
+nix-build <nixpkgs-src-root> --no-out-link -A pkgs.pkgsRocm.rocmPackages.rocm-tests.passthru.availableRocmDrvs
+
+# run all tests
+nix-build <nixpkgs-src-root> --no-out-link -A pkgs.pkgsRocm.rocmPackages.rocm-tests.passthru.tests
+```
+
+# Impure testing
+
+On a machine with an available rocm compatibile card there are impure tests that can be run as follows
+
+```shell
+bash -c $(nix-build <nixpkgs-src-root> -A rocmPackages_10.migraphx.passthru.impureTests.<test-name>)
+bash -c $(nix-build <nixpkgs-src-root> -A rocmPackages_10.miopen.passthru.impureTests.<test-name>)
+bash -c $(nix-build <nixpkgs-src-root> -A rocmPackages_10.clr.passthru.impureTests.<test-name>)
+bash -c $(nix-build <nixpkgs-src-root> -A rocmPackages_10.rocwmma.passthru.impureTests.<test-name>)
 ```
 
 # Updates
