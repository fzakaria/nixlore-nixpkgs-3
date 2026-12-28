From: =?utf-8?q?Domen_Ko=C5=BEar?= <domen@cachix.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] devenv: 2.4.0 -> 2.5.0
Date: Mon, 28 Dec 2026 23:58:37 +0000
Message-ID: <608736.patch.c91513f3507b@nixpkgs.nixlore.dev>
In-Reply-To: <608736@nixpkgs.nixlore.dev>
References: <608736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608736/commits/c91513f3507b0adb7c13994df2d052cb5419d2af
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/cachix/devenv/releases/tag/v2.5.0
Assisted-by: Codex (GPT-6)
---
 pkgs/by-name/de/devenv/package.nix | 42 ++++++++++++------------------
 1 file changed, 16 insertions(+), 26 deletions(-)

diff --git a/pkgs/by-name/de/devenv/package.nix b/pkgs/by-name/de/devenv/package.nix
index c097cb696da1..877072a54dac 100644
--- a/pkgs/by-name/de/devenv/package.nix
+++ b/pkgs/by-name/de/devenv/package.nix
@@ -2,9 +2,7 @@
   lib,
   stdenv,
   useMoldLinker,
-  applyPatches,
   fetchFromGitHub,
-  fetchpatch,
   gitMinimal,
   makeBinaryWrapper,
   cmake,
@@ -21,7 +19,7 @@
   pkg-config,
   glibcLocalesUtf8,
   boehmgc,
-  libghostty-vt-0_1,
+  libghostty-vt,
   zstd,
   llvmPackages,
   nixd,
@@ -30,30 +28,19 @@
 }:
 
 let
-  version = "2.4.0";
-  devenvNixVersion = "2.35";
-  devenvNixRev = "2a2ff1045ef7361212d7eac0c062534538968de6";
+  version = "2.5.0";
 
-  # Patch the source directly to keep Nix's version parseable by nix-bindings.
-  devenvNixSrc = applyPatches {
+  # Keep the Nix fork in sync with devenv's flake.lock.
+  devenvNixVersion = "2.36.1";
+  devenvNixSrc = fetchFromGitHub {
     name = "devenv-nix-${devenvNixVersion}-source";
-    src = fetchFromGitHub {
-      name = "devenv-nix-${devenvNixVersion}-source";
-      owner = "cachix";
-      repo = "nix";
-      rev = devenvNixRev;
-      hash = "sha256-1CSuPNIbGyL2JJjOVg0KU7NWst1yZ6iXGDkiN/3bY5o=";
-    };
-    # Fix ignored nodiscard results when building the pinned Nix fork on Darwin.
-    patches = [
-      (fetchpatch {
-        url = "https://github.com/cachix/nix/commit/34f5e5824de5025c63895ac64457c3a077548fb4.patch";
-        hash = "sha256-bYLhGWpAxyLd50HHt6s7sVlkDEFAJ72Z5fcfWeYxCOo=";
-      })
-    ];
+    owner = "cachix";
+    repo = "nix";
+    rev = "5c2e35ac82dcc8ca0b5bf70b7b53a881840efc23";
+    hash = "sha256-SeLAGbf9GkWqAEiXW0nEvtlhRIjqtQXuLZLfJk+n+zU=";
   };
 
-  nix_components = (nixVersions.nixComponents_2_35.overrideSource devenvNixSrc).overrideScope (
+  nix_components = (nixVersions.nixComponents_2_36.overrideSource devenvNixSrc).overrideScope (
     finalScope: prevScope: {
       version = devenvNixVersion;
     }
@@ -70,10 +57,10 @@ buildRustPackage {
     owner = "cachix";
     repo = "devenv";
     tag = "v${version}";
-    hash = "sha256-MCSbrGsgWXod/Qzk4v5tYO/fev1d5OcEGZ2vzVAvMfQ=";
+    hash = "sha256-DBUJVMF2qBcitrZZO4AU3cu5JPm0LXY2V9eKRdQc5ns=";
   };
 
-  cargoHash = "sha256-ed2k0D5tp7tlvpqXdxr4uGJozI2gvW1Dvz1SSJDR4NI=";
+  cargoHash = "sha256-KYf6guLQmHPPIUuw8fxqryUo76ifsAx14QJFHTivUUU=";
 
   postPatch = ''
     substituteInPlace Cargo.toml \
@@ -109,7 +96,7 @@ buildRustPackage {
     openssl
     sqlite
     dbus
-    libghostty-vt-0_1
+    libghostty-vt
     llvmPackages.clang-unwrapped
     nix_components.nix-expr-c
     nix_components.nix-store-c
@@ -127,6 +114,9 @@ buildRustPackage {
   ];
 
   preCheck = ''
+    # Release-mode tests run in deps/ and cannot find the sibling SecretSpec CLI.
+    export SECRETSPEC_BIN="$PWD/$releaseDir/secretspec"
+
     # Initialize git repo for tests that use git-root-relative imports
     pushd $NIX_BUILD_TOP/source
     git init -b main
