From: "Alex Crawford" <nixpkgs@code.acrawford.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] buildRustPackage: add support for non-default bins
Date: Sun, 23 Feb 2020 06:08:32 +0000
Message-ID: <80869.patch.05b90e2b4a8a@nixpkgs.nixlore.dev>
In-Reply-To: <80869@nixpkgs.nixlore.dev>
References: <80869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80869/commits/05b90e2b4a8af103f6524cc98db54427f0c1f996
X-GitHub-Login: crawford
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some Rust crates can generate multiple executables. In order to build
executables other than the default, cargo's `--bin` flag is necessary.
This patch adds a `buildBins` parameter to `buildRustPackage` so that
these executables may be built.
---
 doc/languages-frameworks/rust.section.md | 11 +++++++++++
 pkgs/build-support/rust/default.nix      |  2 ++
 2 files changed, 13 insertions(+)

diff --git a/doc/languages-frameworks/rust.section.md b/doc/languages-frameworks/rust.section.md
index f23926eee3b6..d66c25315a3f 100644
--- a/doc/languages-frameworks/rust.section.md
+++ b/doc/languages-frameworks/rust.section.md
@@ -73,6 +73,17 @@ pkgs.rustPlatform.buildRustPackage {
 }
 ```
 
+### Building another executable from the crate
+
+To build different executables from the crate's default, use the `buildBins` attribute:
+
+```nix
+pkgs.rustPlatform.buildRustPackage {
+  (...)
+  buildBins = [ "sccache-dist" ];
+}
+```
+
 ## Compiling Rust crates using Nix instead of Cargo
 
 ### Simple operation
diff --git a/pkgs/build-support/rust/default.nix b/pkgs/build-support/rust/default.nix
index 3fdfc0636f94..3708b895711f 100644
--- a/pkgs/build-support/rust/default.nix
+++ b/pkgs/build-support/rust/default.nix
@@ -19,6 +19,7 @@
   # section on the manual and ./README.md.
 , legacyCargoFetcher ? false
 , buildType ? "release"
+, buildBins ? []
 , meta ? {}
 , target ? null
 , cargoVendorDir ? null
@@ -151,6 +152,7 @@ stdenv.mkDerivation (filteredArgs // {
       cargo build \
         ${stdenv.lib.optionalString (buildType == "release") "--release"} \
         --target ${rustTarget} \
+        ${concatStringsSep " " (map (b: "--bin=${b}") buildBins)} \
         --frozen ${concatStringsSep " " cargoBuildFlags}
     )
 
