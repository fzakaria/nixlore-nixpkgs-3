From: "whispers" <vcs@whispers.systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/10] lixPackageSets: remove external doc build
Date: Tue, 15 Dec 2026 22:23:34 +0000
Message-ID: <602979.patch.6344d5ddb00c@nixpkgs.nixlore.dev>
In-Reply-To: <602979@nixpkgs.nixlore.dev>
References: <602979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602979/commits/6344d5ddb00c8b74cdf13f99c2150ca4e71a9e08
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261215222334.JY5hWIkNhwzFtNnn2zcOPTQzclNQ8MLj8owjJkhl_20@z>

this has been integrated into lix proper since 2.92.
---
 .../tools/package-management/lix/common-lix.nix | 17 +----------------
 .../package-management/lix/doc/default.nix      | 16 ----------------
 2 files changed, 1 insertion(+), 32 deletions(-)
 delete mode 100644 pkgs/tools/package-management/lix/doc/default.nix

diff --git a/pkgs/tools/package-management/lix/common-lix.nix b/pkgs/tools/package-management/lix/common-lix.nix
index 0162d1b59495..e03cb36a2ddd 100644
--- a/pkgs/tools/package-management/lix/common-lix.nix
+++ b/pkgs/tools/package-management/lix/common-lix.nix
@@ -3,11 +3,7 @@
   suffix ? "",
   version,
   src,
-  # For Lix versions >= 2.92, Rust sources are in the Lix repository root.
   cargoDeps ? null,
-  # For previous versions, Rust sources are only in a subdirectory for
-  # `lix-doc`.
-  docCargoDeps ? null,
   patches ? [ ],
   knownVulnerabilities ? [ ],
   updateScript ? null,
@@ -15,9 +11,6 @@
   useLicxxbridge ? false,
 }@args:
 
-assert lib.assertMsg (
-  lib.versionOlder version "2.92" -> docCargoDeps != null
-) "`lix-doc` `cargoDeps` must be set for Lix < 2.92";
 assert lib.assertMsg (
   lib.versionAtLeast version "2.92" -> cargoDeps != null
 ) "`cargoDeps` must be set for Lix ≥ 2.92";
@@ -84,12 +77,6 @@ assert lib.assertMsg (
   zstd,
   nixosTests,
   rustPlatform,
-  # Only used for versions before 2.92.
-  lix-doc ? callPackage ./doc {
-    inherit src;
-    version = "${version}${suffix}";
-    cargoDeps = docCargoDeps;
-  },
 
   enableDocumentation ? stdenv.hostPlatform == stdenv.buildPlatform,
   enableStatic ? stdenv.hostPlatform.isStatic,
@@ -117,7 +104,6 @@ assert lib.assertMsg (
 }:
 let
   isLLVMOnly = lib.versionAtLeast version "2.92";
-  hasExternalLixDoc = lib.versionOlder version "2.92";
   isLegacyParser = lib.versionOlder version "2.91";
   hasDtraceSupport = lib.versionAtLeast version "2.93";
   parseToYAML = lib.versionAtLeast version "2.93";
@@ -311,7 +297,6 @@ stdenv.mkDerivation (finalAttrs: {
     rapidcheck
     toml11
   ]
-  ++ lib.optionals hasExternalLixDoc [ lix-doc ]
   ++ lib.optionals (!isLegacyParser) [ pegtl ]
   ++ lib.optionals (lib.versionOlder version "2.94") [ libsodium ]
   # NOTE(Raito): I'd have expected that the LLVM packaging would inject the
@@ -477,7 +462,7 @@ stdenv.mkDerivation (finalAttrs: {
       mkdir -p $devdoc/nix-support
       echo "devdoc internal-api $devdoc/share/doc/nix/internal-api" >> $devdoc/nix-support/hydra-build-products
     ''
-    + lib.optionalString (lib.versionOlder version "2.94" && !hasExternalLixDoc) ''
+    + lib.optionalString (lib.versionOlder version "2.94") ''
       # We do not need static archives.
       rm $out/lib/liblix_doc.a
     ''
diff --git a/pkgs/tools/package-management/lix/doc/default.nix b/pkgs/tools/package-management/lix/doc/default.nix
deleted file mode 100644
index 3e61dc917579..000000000000
--- a/pkgs/tools/package-management/lix/doc/default.nix
+++ /dev/null
@@ -1,16 +0,0 @@
-{
-  src,
-  rustPlatform,
-  version,
-  cargoDeps,
-}:
-
-rustPlatform.buildRustPackage {
-  pname = "lix-doc";
-  sourceRoot = "${src.name or src}/lix-doc";
-  inherit
-    version
-    src
-    cargoDeps
-    ;
-}
