From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hydra: 0-unstable-2026-12-10 -> 0-unstable-2026-12-16
Date: Wed, 16 Dec 2026 23:42:30 +0000
Message-ID: <603452.patch.cc901a319bf2@nixpkgs.nixlore.dev>
In-Reply-To: <603452@nixpkgs.nixlore.dev>
References: <603452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603452/commits/cc901a319bf273069d47a26a083058eec74f1539
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/NixOS/hydra/compare/2485b9e7dee7fc9664166f2c9bfb4887562eec97...7d84cd6c18236da86f8d64107f1d253a37f54f34
(cherry picked from commit f1cb37043eb4b2652551b6de78a84fe5a7ddfd01)
---
 pkgs/by-name/hy/hydra/package.nix  | 41 +++++++++++++++++++++++++-----
 pkgs/by-name/hy/hydra/programs.nix |  2 ++
 2 files changed, 36 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/hy/hydra/package.nix b/pkgs/by-name/hy/hydra/package.nix
index 71462c177231..aa5c71d9679e 100644
--- a/pkgs/by-name/hy/hydra/package.nix
+++ b/pkgs/by-name/hy/hydra/package.nix
@@ -25,15 +25,15 @@
 
 let
   # Keep in sync with the nix input of https://github.com/NixOS/hydra/blob/master/flake.nix
-  nixComponents = nixVersions.nixComponents_2_35;
+  nixComponents = nixVersions.nixComponents_2_36;
 
-  version = "0-unstable-2026-12-10";
+  version = "0-unstable-2026-12-16";
 
   src = fetchFromGitHub {
     owner = "NixOS";
     repo = "hydra";
-    rev = "2485b9e7dee7fc9664166f2c9bfb4887562eec97";
-    hash = "sha256-IOWyiJfqYupzZaIsXkbpoJGVQnCg8oIOr5kmVrwCfqs=";
+    rev = "7d84cd6c18236da86f8d64107f1d253a37f54f34";
+    hash = "sha256-jR7ElrnnZG9tUQEm7gUh3pXuw6dp5qFGoQ2dC2cWxOU=";
   };
 
   # Which programs each of Hydra's programs runs, as `HYDRA_PROGRAM_<NAME>` variables.
@@ -45,6 +45,7 @@ let
   # Every script meson installs, except `hydra-dev-server`.
   scripts = [
     "hydra-backfill-ids"
+    "hydra-config"
     "hydra-create-user"
     "hydra-fetch-input"
     "hydra-init"
@@ -64,6 +65,23 @@ let
     inherit (nixComponents) nix-store;
   };
 
+  # The web app's static files, served under `/static`.
+  hydra-static = stdenv.mkDerivation (finalAttrs: {
+    pname = "hydra-static";
+    inherit version src;
+
+    sourceRoot = "${finalAttrs.src.name}/subprojects/hydra-static";
+
+    strictDeps = true;
+    __structuredAttrs = true;
+
+    nativeBuildInputs = [
+      meson
+      ninja
+      unzip
+    ];
+  });
+
   perlDeps = buildEnv {
     name = "hydra-perl-deps";
     paths = lib.closePropagation (
@@ -92,6 +110,8 @@ let
         CatalystViewTT
         CatalystXRoleApplicator
         CatalystXScriptServerStarman
+        ConfigAny
+        ConfigGeneral
         CryptPassphrase
         CryptJWT
         CryptPassphraseArgon2
@@ -170,7 +190,6 @@ stdenv.mkDerivation (finalAttrs: {
     nukeReferences
     perl
     perlDeps
-    unzip
   ];
 
   buildInputs = [
@@ -221,6 +240,9 @@ stdenv.mkDerivation (finalAttrs: {
         "PERL5LIB"
         ":"
         "${placeholder "out"}/libexec/hydra/lib:${perlPackages.makePerlPath [ perlDeps ]}"
+        "--set"
+        "HYDRA_STATIC_ROOT"
+        "${hydra-static}/share/hydra"
         "--set-default"
         "HYDRA_RELEASE"
         finalAttrs.version
@@ -252,13 +274,18 @@ stdenv.mkDerivation (finalAttrs: {
   ) scripts;
 
   passthru = {
-    inherit hydraPrograms nix-perl perlDeps;
+    inherit
+      hydra-static
+      hydraPrograms
+      nix-perl
+      perlDeps
+      ;
     # Shared by the Rust components built from the same source:
     # hydra-{ad-hoc,builder,evaluator,queue-runner,ws}
     cargoDeps = rustPlatform.fetchCargoVendor {
       inherit (finalAttrs) src;
       name = "hydra-${finalAttrs.version}";
-      hash = "sha256-qcB65lpxY64LYLngMuZa81uH9tOmaZ0UlrGfMnoeW2M=";
+      hash = "sha256-pF6cjyYRSD0Lzt9JnwmCwdpDqTEBPP7D4luKF80b26g=";
     };
     nix = nixComponents.nix-cli;
     tests = { inherit (nixosTests) hydra; };
diff --git a/pkgs/by-name/hy/hydra/programs.nix b/pkgs/by-name/hy/hydra/programs.nix
index 3f37b69198b5..5ad0c21c1973 100644
--- a/pkgs/by-name/hy/hydra/programs.nix
+++ b/pkgs/by-name/hy/hydra/programs.nix
@@ -142,6 +142,8 @@ in
   programs = {
     # Perl, which the wrappers wrap.
     hydra-backfill-ids = webApp;
+    # Reads the configuration, and runs nothing.
+    hydra-config = { };
     hydra-create-user = webApp;
     hydra-init = webApp;
     hydra-s3-backup-collect-garbage = webApp;
