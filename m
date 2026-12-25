From: "sweenu" <contact@sweenu.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] n8n: 2.39.6 -> 3.6.8
Date: Fri, 25 Dec 2026 14:00:12 +0000
Message-ID: <607226.patch.514efa0d3909@nixpkgs.nixlore.dev>
In-Reply-To: <607226@nixpkgs.nixlore.dev>
References: <607226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607226/commits/514efa0d3909795af6dc44f601fb84f102b2697d
X-GitHub-Login: sweenu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
---
 doc/release-notes/rl-2705.section.md |  4 ++++
 pkgs/by-name/n8/n8n/package.nix      | 26 +++++++++++++++++---------
 2 files changed, 21 insertions(+), 9 deletions(-)

diff --git a/doc/release-notes/rl-2705.section.md b/doc/release-notes/rl-2705.section.md
index 9638d0ec3e0a..8eb1bb1524ec 100644
--- a/doc/release-notes/rl-2705.section.md
+++ b/doc/release-notes/rl-2705.section.md
@@ -58,6 +58,10 @@
 
 - `egglog` has been updated from 0.4.0 to 3.0.0, with breaking language changes. See the [upstream changelog](https://github.com/egraphs-good/egglog/blob/v3.0.0/CHANGELOG.md).
 
+- `n8n` has been updated to version 3.
+  Notably, chat hub is now disabled by default (add `chat-hub` to `N8N_ENABLED_MODULES` to keep it), the Execute Sub-workflow node no longer supports the "Local File" and "URL" sources, and n8n now enforces a Content-Security-Policy on its pages.
+  See the [full list of breaking changes](https://docs.n8n.io/changelog/v30-breaking-changes).
+
 - `mautrix-gmessages` has been updated to 26.12, which now builds with goolm by default, and the `withGoolm` argument was removed.
 
 - `suitesparse` no longer builds GraphBLAS, LAGraph and Mongoose. Use `suitesparse-graphblas`, `suitesparse-lagraph` and `mongoose` instead.
diff --git a/pkgs/by-name/n8/n8n/package.nix b/pkgs/by-name/n8/n8n/package.nix
index 90aefea770fa..af79676f9d31 100644
--- a/pkgs/by-name/n8/n8n/package.nix
+++ b/pkgs/by-name/n8/n8n/package.nix
@@ -3,8 +3,9 @@
   lib,
   nixosTests,
   fetchFromGitHub,
-  nodejs,
-  pnpm_11,
+  nodejs_26,
+  nodejs-slim_26,
+  pnpm_12,
   fetchPnpmDeps,
   pnpmConfigHook,
   python3,
@@ -19,6 +20,9 @@
   makeWrapper,
 }:
 let
+  nodejs = nodejs_26;
+  pnpm = pnpm_12.override { nodejs-slim = nodejs-slim_26; };
+
   python = python3.withPackages (
     ps: with ps; [
       websockets
@@ -27,25 +31,29 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "n8n";
-  version = "2.39.6";
+  version = "3.6.8";
 
   src = fetchFromGitHub {
     owner = "n8n-io";
     repo = "n8n";
     tag = "n8n@${finalAttrs.version}";
-    hash = "sha256-fmo0xL6IF6J+D5ZamkoBXyZ4Q8s3l5MeBWaXc39OsTU=";
+    hash = "sha256-ksucgYrQRtiIPptofiHrQcxIdV97lhgePlxo0S+8r20=";
   };
 
   pnpmDeps = fetchPnpmDeps {
     inherit (finalAttrs) pname version src;
-    pnpm = pnpm_11;
-    fetcherVersion = 4;
-    hash = "sha256-yL95w+Jd5I5R6r/qNihvAJ4MX2LMyS9ICZzJnLxHR4s=";
+    inherit pnpm;
+    fetcherVersion = 5;
+    hash = "sha256-0flYncbBhhSotn/EBM28Ys0TAIbAImN1rGYfTsyR5Xw=";
   };
 
+  # 3.x stopped hoisting; without it, peer deps of workspace packages (e.g. zod for
+  # packages/workflow) don't resolve outside upstream's `pnpm deploy` closure
+  pnpmInstallFlags = [ "--shamefully-hoist" ];
+
   nativeBuildInputs = [
     pnpmConfigHook
-    pnpm_11
+    pnpm
     python3 # required to build sqlite3 bindings
     node-gyp # required to build sqlite3 bindings
     makeWrapper
@@ -88,7 +96,7 @@ stdenv.mkDerivation (finalAttrs: {
     rm node_modules/.modules.yaml
     rm packages/nodes-base/dist/types/nodes.json
 
-    CI=true pnpm --ignore-scripts prune --prod -w
+    CI=true pnpm --offline --config.minimum-release-age=0 --shamefully-hoist --ignore-scripts prune --prod -w
     find -type f \( -name "*.ts" -o -name "*.map" \) -exec rm -rf {} +
     rm -rf node_modules/.pnpm/{typescript*,prettier*}
     shopt -s globstar
