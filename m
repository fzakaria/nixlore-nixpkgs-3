From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rust: refactor replace-workspace-values to reduce code duplication
Date: Tue, 01 Dec 2026 12:40:43 +0000
Message-ID: <596092.patch.586c06f963a8@nixpkgs.nixlore.dev>
In-Reply-To: <596092@nixpkgs.nixlore.dev>
References: <596092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596092/commits/586c06f963a8e0028e3228734549b8a38ea3c785
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This now consistently uses writePython3Bin, so we need to add lib.getExe in some places.

Made easier by https://github.com/NixOS/nixpkgs/commit/007a1dad00630c85deaf1f3d10f90693c2f46727
---
 pkgs/build-support/rust/fetch-cargo-vendor.nix   | 12 ++----------
 pkgs/build-support/rust/import-cargo-lock.nix    | 16 +++-------------
 .../rust/replace-workspace-values.nix            | 14 ++++++++++++++
 .../rust/test/import-cargo-lock/default.nix      | 13 +------------
 .../default.nix                                  | 12 ++++++++----
 5 files changed, 28 insertions(+), 39 deletions(-)
 create mode 100644 pkgs/build-support/rust/replace-workspace-values.nix

diff --git a/pkgs/build-support/rust/fetch-cargo-vendor.nix b/pkgs/build-support/rust/fetch-cargo-vendor.nix
index 24cdd60d575e..10abe647eb50 100644
--- a/pkgs/build-support/rust/fetch-cargo-vendor.nix
+++ b/pkgs/build-support/rust/fetch-cargo-vendor.nix
@@ -2,6 +2,7 @@
   lib,
   stdenvNoCC,
   runCommand,
+  callPackage,
   writers,
   python3Packages,
   cargo,
@@ -11,16 +12,7 @@
 }:
 
 let
-  replaceWorkspaceValues = writers.writePython3Bin "replace-workspace-values" {
-    libraries = with python3Packages; [
-      tomli
-      tomli-w
-    ];
-    flakeIgnore = [
-      "E501"
-      "W503"
-    ];
-  } (builtins.readFile ./replace-workspace-values.py);
+  replaceWorkspaceValues = callPackage ./replace-workspace-values.nix { };
 
   nix-prefetch-git' = nix-prefetch-git.override {
     git = gitMinimal;
diff --git a/pkgs/build-support/rust/import-cargo-lock.nix b/pkgs/build-support/rust/import-cargo-lock.nix
index 206732840ac4..1a7a491c0a92 100644
--- a/pkgs/build-support/rust/import-cargo-lock.nix
+++ b/pkgs/build-support/rust/import-cargo-lock.nix
@@ -2,9 +2,9 @@
   fetchgit,
   fetchurl,
   lib,
-  writers,
   python3Packages,
   runCommand,
+  callPackage,
   cargo,
   jq,
 }:
@@ -61,17 +61,7 @@ let
     };
 
   # Replaces values inherited by workspace members.
-  replaceWorkspaceValues = writers.writePython3 "replace-workspace-values" {
-    libraries = with python3Packages; [
-      tomli
-      tomli-w
-    ];
-    flakeIgnore = [
-      "E501"
-      "W503"
-    ];
-  } (readFile ./replace-workspace-values.py);
-
+  replaceWorkspaceValues = callPackage ./replace-workspace-values.nix { };
 in
 {
   # Cargo lock file
@@ -271,7 +261,7 @@ let
 
           if grep -q workspace "$out/Cargo.toml"; then
             chmod u+w "$out/Cargo.toml"
-            ${replaceWorkspaceValues} "$out/Cargo.toml" "$(cd "$tree" && ${cargo}/bin/cargo metadata --format-version 1 --no-deps --manifest-path $crateCargoTOML | ${jq}/bin/jq -r .workspace_root)/Cargo.toml"
+            ${lib.getExe replaceWorkspaceValues} "$out/Cargo.toml" "$(cd "$tree" && ${cargo}/bin/cargo metadata --format-version 1 --no-deps --manifest-path $crateCargoTOML | ${jq}/bin/jq -r .workspace_root)/Cargo.toml"
           fi
 
           # Cargo is happy with empty metadata.
diff --git a/pkgs/build-support/rust/replace-workspace-values.nix b/pkgs/build-support/rust/replace-workspace-values.nix
new file mode 100644
index 000000000000..02a638194107
--- /dev/null
+++ b/pkgs/build-support/rust/replace-workspace-values.nix
@@ -0,0 +1,14 @@
+{
+  writers,
+  python3Packages,
+}:
+writers.writePython3Bin "replace-workspace-values" {
+  libraries = with python3Packages; [
+    tomli
+    tomli-w
+  ];
+  flakeIgnore = [
+    "E501"
+    "W503"
+  ];
+} (builtins.readFile ./replace-workspace-values.py)
diff --git a/pkgs/build-support/rust/test/import-cargo-lock/default.nix b/pkgs/build-support/rust/test/import-cargo-lock/default.nix
index b646585592b9..f5b2517dfe5c 100644
--- a/pkgs/build-support/rust/test/import-cargo-lock/default.nix
+++ b/pkgs/build-support/rust/test/import-cargo-lock/default.nix
@@ -1,8 +1,6 @@
 {
   callPackage,
   maturin,
-  writers,
-  python3Packages,
 }:
 
 # Build like this from nixpkgs root:
@@ -21,15 +19,6 @@
   maturin = maturin.tests.pyo3;
   v1 = callPackage ./v1 { };
   gitDependencyWorkspaceInheritance = callPackage ./git-dependency-workspace-inheritance {
-    replaceWorkspaceValues = writers.writePython3 "replace-workspace-values" {
-      libraries = with python3Packages; [
-        tomli
-        tomli-w
-      ];
-      flakeIgnore = [
-        "E501"
-        "W503"
-      ];
-    } (builtins.readFile ../../replace-workspace-values.py);
+    replaceWorkspaceValues = callPackage ../../replace-workspace-values.nix { };
   };
 }
diff --git a/pkgs/build-support/rust/test/import-cargo-lock/git-dependency-workspace-inheritance/default.nix b/pkgs/build-support/rust/test/import-cargo-lock/git-dependency-workspace-inheritance/default.nix
index e0f64510d61a..f08c3d34c09b 100644
--- a/pkgs/build-support/rust/test/import-cargo-lock/git-dependency-workspace-inheritance/default.nix
+++ b/pkgs/build-support/rust/test/import-cargo-lock/git-dependency-workspace-inheritance/default.nix
@@ -1,15 +1,19 @@
-{ replaceWorkspaceValues, runCommand }:
+{
+  lib,
+  replaceWorkspaceValues,
+  runCommand,
+}:
 
 runCommand "git-dependency-workspace-inheritance-test" { } ''
   cp --no-preserve=mode ${./crate.toml} "$out"
-  ${replaceWorkspaceValues} "$out" ${./workspace.toml}
+  ${lib.getExe replaceWorkspaceValues} "$out" ${./workspace.toml}
   diff -u "$out" ${./want.toml}
 
   cp --no-preserve=mode ${./crate_lints.toml} "$out"
-  ${replaceWorkspaceValues} "$out" ${./workspace.toml}
+  ${lib.getExe replaceWorkspaceValues} "$out" ${./workspace.toml}
   diff -u "$out" ${./want_lints.toml}
 
   cp --no-preserve=mode ${./crate_missing_field.toml} "$out"
-  ${replaceWorkspaceValues} "$out" ${./workspace.toml}
+  ${lib.getExe replaceWorkspaceValues} "$out" ${./workspace.toml}
   diff -u "$out" ${./want_missing_field.toml}
 ''
