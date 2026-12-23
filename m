From: "Peter Kolloch" <info@eigenvalue.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] buildRustCrate: include the source and patches in the metadata hash
Date: Wed, 23 Dec 2026 15:40:00 +0000
Message-ID: <606522.patch.7c271aacfc01@nixpkgs.nixlore.dev>
In-Reply-To: <606522@nixpkgs.nixlore.dev>
References: <606522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606522/commits/7c271aacfc01082a036440f488b4ab25a5908bcb
X-GitHub-Login: kolloch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.6)
---
 .../rust/build-rust-crate/default.nix         | 11 +++
 .../rust/build-rust-crate/test/default.nix    | 98 +++++++++++++++++++
 2 files changed, 109 insertions(+)

diff --git a/pkgs/build-support/rust/build-rust-crate/default.nix b/pkgs/build-support/rust/build-rust-crate/default.nix
index 574af45c0575..7b533fe120fc 100644
--- a/pkgs/build-support/rust/build-rust-crate/default.nix
+++ b/pkgs/build-support/rust/build-rust-crate/default.nix
@@ -510,6 +510,10 @@ lib.makeOverridable
         libPath = lib.optionalString (crate ? libPath) crate.libPath;
 
         # Seed the symbol hashes with something unique every time.
+        #
+        # This is needed to disambiguate crates with the same name
+        # that end up as dependencies of the same crate.
+        #
         # https://doc.rust-lang.org/1.0.0/rustc/metadata/loader/index.html#frobbing-symbols
         metadata =
           let
@@ -524,6 +528,13 @@ lib.makeOverridable
               + depsMetadata
               + "___"
               + stdenv.hostPlatform.rust.rustcTarget
+              + "___"
+              # The caller of buildRustCrate can override the src of
+              # the crate -- by default, the crate is assumed to be public
+              # and fetched from the crate registry paths.
+              + lib.optionalString (src != null) "${src}"
+              + "___"
+              + lib.concatMapStrings (patch: "${patch}___") (crate.patches or patches)
             );
           in
           lib.substring 0 10 hashedMetadata;
diff --git a/pkgs/build-support/rust/build-rust-crate/test/default.nix b/pkgs/build-support/rust/build-rust-crate/test/default.nix
index c7fe6f461d01..8b07abfc1d7e 100644
--- a/pkgs/build-support/rust/build-rust-crate/test/default.nix
+++ b/pkgs/build-support/rust/build-rust-crate/test/default.nix
@@ -1299,6 +1299,104 @@ rec {
 
             touch $out
           '';
+
+      # Two crates with the same name and version but different sources (e.g.
+      # from crates.io and git) in one dependency graph. Their libraries need
+      # different file names, or one replaces the other in `target/deps`.
+      sameVersionDifferentSourcesTest =
+        let
+          mkShared =
+            value:
+            mkHostCrate {
+              crateName = "shared";
+              src = mkFile "src/lib.rs" "pub fn value() -> i32 { ${toString value} }";
+            };
+          mkUser =
+            crateName: value:
+            mkHostCrate {
+              inherit crateName;
+              src = mkFile "src/lib.rs" "pub fn value() -> i32 { shared::value() }";
+              edition = "2021";
+              dependencies = [ (mkShared value) ];
+            };
+          bin = mkHostCrate {
+            crateName = "same-version-different-sources";
+            src = mkFile "src/main.rs" ''
+              fn main() {
+                assert_eq!(user_a::value(), 1);
+                assert_eq!(user_b::value(), 2);
+              }
+            '';
+            edition = "2021";
+            dependencies = [
+              (mkUser "user_a" 1)
+              (mkUser "user_b" 2)
+            ];
+          };
+        in
+        runCommand "same-version-different-sources-test" { nativeBuildInputs = [ bin ]; } ''
+          ${
+            if stdenv.hostPlatform == stdenv.buildPlatform then
+              "same-version-different-sources"
+            else
+              "test -x ${bin}/bin/same-version-different-sources"
+          }
+          touch $out
+        '';
+
+      sameVersionDifferentPatchesTest =
+        let
+          sharedSrc = mkFile "src/lib.rs" ''
+            pub fn value() -> i32 { 1 }
+          '';
+          patch = writeTextFile {
+            name = "value-2.patch";
+            text = ''
+              --- a/src/lib.rs
+              +++ b/src/lib.rs
+              @@ -1 +1 @@
+              -pub fn value() -> i32 { 1 }
+              +pub fn value() -> i32 { 2 }
+            '';
+          };
+          mkUser =
+            crateName: patches:
+            mkHostCrate {
+              inherit crateName;
+              src = mkFile "src/lib.rs" "pub fn value() -> i32 { shared::value() }";
+              edition = "2021";
+              dependencies = [
+                (mkHostCrate {
+                  crateName = "shared";
+                  src = sharedSrc;
+                  inherit patches;
+                })
+              ];
+            };
+          bin = mkHostCrate {
+            crateName = "same-version-different-patches";
+            src = mkFile "src/main.rs" ''
+              fn main() {
+                assert_eq!(user_a::value(), 1);
+                assert_eq!(user_b::value(), 2);
+              }
+            '';
+            edition = "2021";
+            dependencies = [
+              (mkUser "user_a" [ ])
+              (mkUser "user_b" [ patch ])
+            ];
+          };
+        in
+        runCommand "same-version-different-patches-test" { nativeBuildInputs = [ bin ]; } ''
+          ${
+            if stdenv.hostPlatform == stdenv.buildPlatform then
+              "same-version-different-patches"
+            else
+              "test -x ${bin}/bin/same-version-different-patches"
+          }
+          touch $out
+        '';
     }
   );
   test = releaseTools.aggregate {
