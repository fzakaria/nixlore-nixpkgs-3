From: "James Beddek" <telans@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] shoko-webui: 2.5.9 -> 2.6.1
Date: Tue, 29 Dec 2026 11:50:17 +0000
Message-ID: <608900.patch.522d6788ca9a@nixpkgs.nixlore.dev>
In-Reply-To: <608900@nixpkgs.nixlore.dev>
References: <608900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608900/commits/522d6788ca9ae49b727a3e3d49efe5d16b173da2
X-GitHub-Login: telans
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.6)
---
 pkgs/by-name/sh/shoko-webui/no-commit-hash.patch |  8 +++-----
 pkgs/by-name/sh/shoko-webui/package.nix          | 16 +++++++++++-----
 2 files changed, 14 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/sh/shoko-webui/no-commit-hash.patch b/pkgs/by-name/sh/shoko-webui/no-commit-hash.patch
index 62fb78419061..30853bc41369 100644
--- a/pkgs/by-name/sh/shoko-webui/no-commit-hash.patch
+++ b/pkgs/by-name/sh/shoko-webui/no-commit-hash.patch
@@ -1,20 +1,18 @@
-diff --git a/vite.config.mjs b/vite.config.mjs
-index 481b319..186ba94 100644
 --- a/vite.config.mjs
 +++ b/vite.config.mjs
 @@ -1,6 +1,5 @@
  import path from 'path';
  import { writeFile } from 'fs/promises';
 -import childProcess from 'child_process';
- import pkg from './package.json';
+ import pkg from './package.json' with { type: 'json' };
  
  import { defineConfig } from 'vite';
-@@ -54,7 +53,7 @@ export default defineConfig(async () => {
+@@ -75,7 +74,7 @@
  });
  
  async function setupEnv(isDebug) {
 -  const gitHash = childProcess.execSync("git log --pretty=format:'%h' -n 1").toString().replace(/["']/g, '');
 +  const gitHash = '';
    const appVersion = pkg.version;
+   const minimumServerVersion = '6.0.0-dev.520';
  
-   process.env.VITE_GITHASH = gitHash;
diff --git a/pkgs/by-name/sh/shoko-webui/package.nix b/pkgs/by-name/sh/shoko-webui/package.nix
index df0f653cdc03..4facc5832490 100644
--- a/pkgs/by-name/sh/shoko-webui/package.nix
+++ b/pkgs/by-name/sh/shoko-webui/package.nix
@@ -14,13 +14,13 @@ let
 in
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "shoko-webui";
-  version = "2.5.9";
+  version = "2.6.1";
 
   src = fetchFromGitHub {
     owner = "ShokoAnime";
     repo = "Shoko-WebUI";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-mHBflHehCnwCkh4K271vo30rfoQa+3xLos0d7P/kKvE=";
+    hash = "sha256-KwtAAd4vE6uJerFOGSCDIBLehTOhccvFWHjn1Q3k3KI=";
   };
 
   # Avoid requiring git as a build time dependency. It's used for version
@@ -28,11 +28,17 @@ stdenvNoCC.mkDerivation (finalAttrs: {
   # declaratively anyway.
   patches = [ ./no-commit-hash.patch ];
 
+  # The version in package.json is only set by upstream's release workflow.
+  postPatch = ''
+    substituteInPlace vite.config.mjs \
+      --replace-fail "pkg.version" "'${finalAttrs.version}'"
+  '';
+
   pnpmDeps = fetchPnpmDeps {
     inherit (finalAttrs) pname version src;
     inherit pnpm;
     fetcherVersion = 3;
-    hash = "sha256-0ZXXfP6iHyd5zlUQruS3MZADkuucygXrUPRKNCNYA7k=";
+    hash = "sha256-br70KFFsx3vO9MeAhE8uuORPwrEA9mxJwV9jjsvC1Dw=";
   };
 
   nativeBuildInputs = [
@@ -53,10 +59,10 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     runHook postInstall
   '';
 
-  passthru.updateSript = nix-update-script {
+  passthru.updateScript = nix-update-script {
     extraArgs = [
       "--version-regex"
-      ''v([0-9]+\.[0-9]+\.[0-9]+).*''
+      ''v([0-9]+\.[0-9]+\.[0-9]+)$''
     ];
   };
 
