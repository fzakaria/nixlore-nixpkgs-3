From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] deltachat-desktop: 2.69.2 -> 2.73.1
Date: Sun, 27 Dec 2026 08:01:10 +0000
Message-ID: <607948.patch.5845cb0f90ba@nixpkgs.nixlore.dev>
In-Reply-To: <607948@nixpkgs.nixlore.dev>
References: <607948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607948/commits/5845cb0f90ba052968341de21fac9d7dccc11b94
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/deltachat/deltachat-desktop/compare/v2.69.2...v2.73.1

Changelog: https://github.com/deltachat/deltachat-desktop/blob/v2.73.1/CHANGELOG.md
---
 pkgs/by-name/de/deltachat-desktop/package.nix | 38 +++++++++++++------
 1 file changed, 26 insertions(+), 12 deletions(-)

diff --git a/pkgs/by-name/de/deltachat-desktop/package.nix b/pkgs/by-name/de/deltachat-desktop/package.nix
index 414d0e1d3841..10be9f8fbde0 100644
--- a/pkgs/by-name/de/deltachat-desktop/package.nix
+++ b/pkgs/by-name/de/deltachat-desktop/package.nix
@@ -3,12 +3,13 @@
   copyDesktopItems,
   electron_45,
   fetchFromGitHub,
+  fetchpatch,
   deltachat-rpc-server,
   makeDesktopItem,
   makeWrapper,
   nodejs,
   pkg-config,
-  pnpm_11,
+  pnpm_12,
   fetchPnpmDeps,
   pnpmConfigHook,
   python3,
@@ -21,38 +22,51 @@
 
 let
   deltachat-rpc-server' = deltachat-rpc-server.overrideAttrs rec {
-    version = "2.69.0";
+    version = "2.73.0";
     src = fetchFromGitHub {
       owner = "chatmail";
       repo = "core";
       tag = "v${version}";
-      hash = "sha256-clMsgJ0Qq4SI3hXwbl0mHMd7+lir9n624DR/ThteC9A=";
+      hash = "sha256-69TMQkhj0S8FkeKE/IfIqo6AFly3JiJXz7kTYIlJqSk=";
     };
     cargoDeps = rustPlatform.fetchCargoVendor {
       pname = "chatmail-core";
       inherit version src;
-      hash = "sha256-g0V81l7FQFyQloHJ3hQAp3p+2QPjbIa/zBJEarrPU4g=";
+      hash = "sha256-9mUDfE9k26SLWoBEaC8bNoTvw3s2N1iv5EYt0r8wMbs=";
     };
   };
   electron = electron_45;
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "deltachat-desktop";
-  version = "2.69.2";
+  version = "2.73.1";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "deltachat";
     repo = "deltachat-desktop";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-WHNQuG6soNyp9OD15KWwQRdeoGQZsOQrYASAS7EVZyE=";
+    hash = "sha256-QcBF+U4r8V2brTNMqHWsOk8F/6nZVvqkEeXIb5zl6VY=";
   };
 
+  patches = [
+    (fetchpatch {
+      name = "make-emoji-mart-patch-compatible-with-all-pnpm-v12-versions.patch";
+      url = "https://github.com/deltachat/deltachat-desktop/commit/454d02332c95b6ae9c462ff8e6d2fa9d5f56582a.patch";
+      hash = "sha256-yYbprJNpN74hrZKl9HkmWliBKrsx78ZFJbaAHDnR3RY=";
+    })
+  ];
+
   pnpmDeps = fetchPnpmDeps {
-    inherit (finalAttrs) pname version src;
-    pnpm = pnpm_11;
+    inherit (finalAttrs)
+      pname
+      version
+      src
+      patches
+      ;
+    pnpm = pnpm_12;
     fetcherVersion = 4;
-    hash = "sha256-hWv0PnU/4qM3/u1XkCSNHu77+pgIOkx9L/f9U8e5Ugw=";
+    hash = "sha256-cwMTfYJcxz2bLpRiD44q80DHag0cWOcqpqFtu9NQgHM=";
   };
 
   strictDeps = true;
@@ -63,7 +77,7 @@ stdenv.mkDerivation (finalAttrs: {
     nodejs
     pkg-config
     pnpmConfigHook
-    pnpm_11
+    pnpm_12
     python3
   ]
   ++ lib.optionals stdenv.hostPlatform.isLinux [
@@ -80,12 +94,12 @@ stdenv.mkDerivation (finalAttrs: {
     runHook preBuild
 
     test \
-      $(yq -r '.catalogs.default."@deltachat/jsonrpc-client".version' pnpm-lock.yaml) \
+      $(yq -r '.catalogs.default."@deltachat/jsonrpc-client".version // empty' pnpm-lock.yaml) \
       = ${deltachat-rpc-server'.version} \
       || (echo "error: deltachat-rpc-server version does not match jsonrpc-client" && exit 1)
 
     test \
-      $(yq -r '.importers."packages/target-electron".devDependencies.electron.version' pnpm-lock.yaml | grep -E -o "^[0-9]+") \
+      $(yq -r '.importers."packages/target-electron".devDependencies.electron.version // empty' pnpm-lock.yaml | grep -E -o "^[0-9]+") \
       = ${lib.versions.major electron.version} \
       || (echo 'error: electron version doesn not match package-lock.json' && exit 1)
 
