From: "teutat3s" <10206665+teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] element-desktop: 1.12.33 -> 1.12.38
Date: Mon, 21 Dec 2026 02:19:01 +0000
Message-ID: <605316.patch.d74597476c3c@nixpkgs.nixlore.dev>
In-Reply-To: <605316@nixpkgs.nixlore.dev>
References: <605316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605316/commits/d74597476c3ce95315c8dcf648a212c852b88b69
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/element-hq/element-web/releases/tag/v1.12.38
Diff: https://github.com/element-hq/element-web/compare/v1.12.33...v1.12.38

Security fixes:
- GHSA-4crj-gcvp-hvww (Critical)
- GHSA-8fmh-74r3-896m (High)
- GHSA-89q7-hxw8-r9wg (Moderate)
- GHSA-p3h8-qrg2-7vv2 (Moderate)
- GHSA-rfx9-27rr-8754 (Moderate)
- GHSA-j29r-r7hh-58p6 (Moderate)

(cherry picked from commit 021b389cf419ef3763289923202645cc3ba2a1e8)
---
 pkgs/by-name/el/element-desktop/package.nix   | 27 ++++--
 .../el/element-web-unwrapped/package.nix      | 87 ++++---------------
 2 files changed, 36 insertions(+), 78 deletions(-)

diff --git a/pkgs/by-name/el/element-desktop/package.nix b/pkgs/by-name/el/element-desktop/package.nix
index 36b62357ea70..d77fd2299468 100644
--- a/pkgs/by-name/el/element-desktop/package.nix
+++ b/pkgs/by-name/el/element-desktop/package.nix
@@ -5,7 +5,7 @@
   makeWrapper,
   makeDesktopItem,
   nodejs,
-  electron_44,
+  electron_45,
   element-web,
   callPackage,
   typescript_7,
@@ -17,7 +17,7 @@
   commandLineArgs ? "",
   fetchPnpmDeps,
   pnpmConfigHook,
-  pnpm_11,
+  pnpm_12,
   faketty,
   asar,
   copyDesktopItems,
@@ -26,19 +26,19 @@
 }:
 
 let
-  pnpm = pnpm_11;
-  electron = electron_44;
+  pnpm = pnpm_12;
+  electron = electron_45;
   seshat = callPackage ./seshat { };
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "element-desktop";
-  version = "1.12.33";
+  version = "1.12.38";
 
   src = fetchFromGitHub {
     owner = "element-hq";
     repo = "element-web";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-eNa91kkOPH4su4xp5Nejrd6Y1gnrNjHhjfoLRckpxAY=";
+    hash = "sha256-DHb5ThUo1yUPgeiGvjo1Z6jqDzQ0sJtgzr08o473l0M=";
   };
 
   pnpmDeps = fetchPnpmDeps {
@@ -48,11 +48,16 @@ stdenv.mkDerivation (finalAttrs: {
       src
       ;
     inherit pnpm;
-    fetcherVersion = 4;
-    hash = "sha256-x/fZlTMVrsYUzZJWZ6RTeDhrKh0Si+mnTbx0eESP/qM=";
+    fetcherVersion = 5;
+    hash = "sha256-b1z7NrRVdyyUsBjPDZevefWqM9E3ftoRogsJCmTMrQE=";
   };
 
-  env.ELECTRON_SKIP_BINARY_DOWNLOAD = "1";
+  env = {
+    ELECTRON_SKIP_BINARY_DOWNLOAD = "1";
+  }
+  // lib.optionalAttrs stdenv.hostPlatform.isDarwin {
+    NX_DAEMON = "false";
+  };
 
   nativeBuildInputs = [
     asar
@@ -91,6 +96,10 @@ stdenv.mkDerivation (finalAttrs: {
     cd ../../
   '';
 
+  preBuild = lib.optionalString stdenv.hostPlatform.isDarwin ''
+    patchShebangs apps/*/node_modules/.bin packages/*/node_modules/.bin
+  '';
+
   # faketty is required to work around a bug in nx.
   # See: https://github.com/nrwl/nx/issues/22445
   buildPhase = ''
diff --git a/pkgs/by-name/el/element-web-unwrapped/package.nix b/pkgs/by-name/el/element-web-unwrapped/package.nix
index b4f402715efb..e47b586f9701 100644
--- a/pkgs/by-name/el/element-web-unwrapped/package.nix
+++ b/pkgs/by-name/el/element-web-unwrapped/package.nix
@@ -5,72 +5,14 @@
   jq,
   nodejs,
   jitsi-meet,
-  element-call,
   fetchPnpmDeps,
-  pnpm_11,
+  pnpm_12,
   pnpmConfigHook,
   faketty,
 }:
 
 let
-  pnpm = pnpm_11;
-  element-call-component = element-call.overrideAttrs (
-    finalAttrs: previousAttrs: {
-      pname = "element-call-component";
-      version = "0-unstable-2026-10-11";
-
-      src = fetchFromGitHub {
-        owner = "element-hq";
-        repo = "element-call";
-        rev = "6438c18b73773904557baa0b359f3ebed1be76e2";
-        hash = "sha256-A2+siwOyGjqoC/9anm5X3CsRe8iGMU+koYuASCbgjoE=";
-      };
-
-      pnpmDeps = fetchPnpmDeps {
-        inherit (finalAttrs) pname version src;
-        inherit pnpm;
-        fetcherVersion = 4;
-        hash = "sha256-azoAg2QMTyDVPK7tN5M8o9rycAnpQNcozDjInX6gQv8=";
-      };
-
-      matrix-js-sdk = element-call.matrix-js-sdk.overrideAttrs (sdkAttrs: {
-        version = "43.0.0-unstable-2026-10-01";
-
-        src = fetchFromGitHub {
-          owner = "matrix-org";
-          repo = "matrix-js-sdk";
-          rev = "fa4772a4ddd335a5a8bfbf8bb21df49b70f7a999";
-          hash = "sha256-ldquetRKrjgI+YN2zp6mXzqEqSpBFqKCwJw8UEoD+gY=";
-        };
-
-        pnpmDeps = fetchPnpmDeps {
-          inherit (sdkAttrs) pname version src;
-          inherit pnpm;
-          fetcherVersion = 4;
-          hash = "sha256-TPr/z7D9FkvToUE1gQEZwXMMllx5U224s8+O9yNT2BM=";
-        };
-      });
-
-      buildPhase = ''
-        runHook preBuild
-        cp -r ${finalAttrs.matrix-js-sdk}/* node_modules/matrix-js-sdk/
-        pnpm build:component
-        runHook postBuild
-      '';
-
-      installPhase = ''
-        runHook preInstall
-        cp -r component $out
-        runHook postInstall
-      '';
-
-      passthru.tests = { };
-      meta = previousAttrs.meta // {
-        changelog = "https://github.com/element-hq/element-call/commits/${finalAttrs.src.rev}";
-        description = "Element Call React component";
-      };
-    }
-  );
+  pnpm = pnpm_12;
   noPhoningHome = {
     disable_guests = true; # disable automatic guest account registration at matrix.org
   };
@@ -83,21 +25,25 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "element-web";
-  version = "1.12.33";
+  version = "1.12.38";
 
   src = fetchFromGitHub {
     owner = "element-hq";
     repo = "element-web";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-eNa91kkOPH4su4xp5Nejrd6Y1gnrNjHhjfoLRckpxAY=";
+    hash = "sha256-DHb5ThUo1yUPgeiGvjo1Z6jqDzQ0sJtgzr08o473l0M=";
   };
 
   pnpmDeps = fetchPnpmDeps {
     pname = "element";
     inherit (finalAttrs) version src;
     inherit pnpm;
-    fetcherVersion = 4;
-    hash = "sha256-x/fZlTMVrsYUzZJWZ6RTeDhrKh0Si+mnTbx0eESP/qM=";
+    fetcherVersion = 5;
+    hash = "sha256-b1z7NrRVdyyUsBjPDZevefWqM9E3ftoRogsJCmTMrQE=";
+  };
+
+  env = lib.optionalAttrs stdenv.hostPlatform.isDarwin {
+    NX_DAEMON = "false";
   };
 
   nativeBuildInputs = [
@@ -108,17 +54,22 @@ stdenv.mkDerivation (finalAttrs: {
     faketty
   ];
 
+  # pnpmConfigHook only patches shebangs in the root node_modules. Workspace bin
+  # shims keep `#!/bin/sh`, i.e. bash 3.2 on Darwin, whose `command -p -v` answers
+  # from PATH, so the shims call `command -p sed` and fail in the sandbox.
+  preBuild = lib.optionalString stdenv.hostPlatform.isDarwin ''
+    patchShebangs apps/*/node_modules/.bin packages/*/node_modules/.bin
+  '';
+
   # faketty is required to work around a bug in nx.
   # See: https://github.com/nrwl/nx/issues/22445
   buildPhase = ''
     runHook preBuild
 
-    cp -r ${element-call-component}/dist apps/web/node_modules/@element-hq/element-call-component/
-
     cd apps/web
 
     export VERSION=${finalAttrs.version}
-    faketty pnpm run build
+    faketty pnpm run build --outputStyle=static
 
     runHook postBuild
   '';
@@ -134,8 +85,6 @@ stdenv.mkDerivation (finalAttrs: {
     runHook postInstall
   '';
 
-  passthru = { inherit element-call-component; };
-
   meta = {
     description = "Matrix client for the web";
     homepage = "https://element.io/";
