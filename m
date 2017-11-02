From: "pe@pijul.org" <pe@pijul.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 37/48] Updates after the latest review
Date: Thu, 02 Nov 2017 20:08:27 +0000
Message-ID: <31150.patch.240fc52cc9dd@nixpkgs.nixlore.dev>
In-Reply-To: <31150@nixpkgs.nixlore.dev>
References: <31150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31150/commits/240fc52cc9dddfade45682e3f4312a2affd5e558
X-GitHub-Login: P-E-Meunier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/languages-frameworks/rust.md       | 35 +++++++++++++++++++++++---
 pkgs/build-support/rust/carnix.nix     |  2 +-
 pkgs/build-support/rust/rust-utils.nix | 13 +++++++---
 3 files changed, 42 insertions(+), 8 deletions(-)

diff --git a/doc/languages-frameworks/rust.md b/doc/languages-frameworks/rust.md
index 62bac9f30933..2d231656cc9d 100644
--- a/doc/languages-frameworks/rust.md
+++ b/doc/languages-frameworks/rust.md
@@ -152,9 +152,36 @@ let
   };
 in
 
-hello_0_1_0.override { crateOverrides = overrides; };
+hello_0_1_0.override { crateOverrides = overrides; }
 ```
 
+Here, `crateOverrides` is expected to be a attribute set, where the
+key is the crate name without version number and the value a function.
+The function gets all attributes passed to `buildRustCrate` as first
+argument and returns a set that contains all attribute that should be
+overwritten.
+
+For more complicated cases, such as when parts of the crate's
+derivation depend on the the crate's version, the `attrs` argument of
+the override above can be read, as in the following example, which
+patches the derivation:
+
+```
+let
+  defaultOverrides = callPackage <nixpkgs/pkgs/build-support/rust/defaultCrateOverrides.nix> {};
+  overrides = defaultOverrides // {
+    imaginary-timezone-crate = attrs: lib.optionalAttrs (lib.versionAtLeast attrs.version "1.0")  {
+      postPatch = ''
+        substituteInPlace lib/zoneinfo.rs \
+          --replace "/usr/share/zoneinfo" "${tzdata}/share/zoneinfo"
+      '';
+    };
+  };
+in
+hello_0_1_0.override { crateOverrides = overrides; }
+```
+
+
 Three more parameters can be overridden:
 
 - The version of rustc used to compile the crate:
@@ -163,13 +190,15 @@ Three more parameters can be overridden:
   hello_0_1_0.override { rust = pkgs.rust; };
   ```
 
-- Whether to build in release mode or debug mode (release mode by default):
+- Whether to build in release mode or debug mode (release mode by
+  default):
 
   ```
   hello_0_1_0.override { release = false; };
   ```
 
-- Whether to print the commands sent to rustc when building (equivalent to `--verbose` in cargo:
+- Whether to print the commands sent to rustc when building
+  (equivalent to `--verbose` in cargo:
 
   ```
   hello_0_1_0.override { verbose = false; };
diff --git a/pkgs/build-support/rust/carnix.nix b/pkgs/build-support/rust/carnix.nix
index e7a707a88478..0c825ce24707 100644
--- a/pkgs/build-support/rust/carnix.nix
+++ b/pkgs/build-support/rust/carnix.nix
@@ -1,4 +1,4 @@
-{ buildPlatform, buildRustCrate, fetchgit, ... }:
+{ buildPlatform, buildRustCrate, fetchgit }:
 let kernel = buildPlatform.parsed.kernel.name;
     abi = buildPlatform.parsed.abi.name;
     aho_corasick_0_6_3_ = { dependencies?[], buildDependencies?[], features?[] }: buildRustCrate {
diff --git a/pkgs/build-support/rust/rust-utils.nix b/pkgs/build-support/rust/rust-utils.nix
index 0e9458bab11c..b95662e26c0d 100644
--- a/pkgs/build-support/rust/rust-utils.nix
+++ b/pkgs/build-support/rust/rust-utils.nix
@@ -252,14 +252,19 @@ let buildCrate = { crateName, crateVersion, crateAuthors, buildDependencies,
        fi
 
       mkdir -p target/bin
-      echo "${crateBin}" | sed -n 1'p' | tr ',' '\n' | while read BIN; do
+      echo "${crateBin}" | sed -n 1'p' 1 | tr ',' '\n' | while read BIN; do
          if [ ! -z "$BIN" ]; then
            build_bin $BIN
          fi
       done
-      if [[ (-z "${crateBin}") && (-e src/main.rs) ]]; then
-         build_bin ${crateName} src/main.rs
-      fi
+      ${lib.optionalString (crateBin == "") ''
+        if [[ -e src/main.rs ]]; then
+          build_bin ${crateName} src/main.rs
+        fi
+        for i in src/bin/*.rs; do #*/
+          build_bin "$(basename $i .rs)" "$i"
+        done
+      ''}
       # Remove object files to avoid "wrong ELF type"
       find target -type f -name "*.o" -print0 | xargs -0 rm -f
       runHook postBuild
