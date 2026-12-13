From: "dfjay" <mail@dfjay.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] svelte-language-server: 0.18.8 -> 0.19.2
Date: Sun, 13 Dec 2026 12:00:24 +0000
Message-ID: <601814.patch.ff60fbb9522b@nixpkgs.nixlore.dev>
In-Reply-To: <601814@nixpkgs.nixlore.dev>
References: <601814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601814/commits/ff60fbb9522b990cc50314a3d176137f11b688b0
X-GitHub-Login: dfjay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/sveltejs/language-tools/releases/tag/svelte-language-server%400.19.2
Assisted-by: Pi (OpenAI GPT-6.3 Astra)
---
 .../sv/svelte-language-server/package.nix     | 20 +++++++++++++++----
 1 file changed, 16 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/sv/svelte-language-server/package.nix b/pkgs/by-name/sv/svelte-language-server/package.nix
index 41be56538766..c41521f412b2 100644
--- a/pkgs/by-name/sv/svelte-language-server/package.nix
+++ b/pkgs/by-name/sv/svelte-language-server/package.nix
@@ -14,13 +14,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "svelte-language-server";
-  version = "0.18.8";
+  version = "0.19.2";
 
   src = fetchFromGitHub {
     owner = "sveltejs";
     repo = "language-tools";
     tag = "svelte-language-server@${finalAttrs.version}";
-    hash = "sha256-acqwp1WZ//ydZnA8tIn3e0upLsd8pkiGM2bKREUobsI=";
+    hash = "sha256-M8edyVJnkcEUIY9Al23Xy33h1LoOAs1TFZ+euy+57v0=";
   };
 
   pnpmWorkspaces = [ "svelte-language-server..." ];
@@ -34,7 +34,7 @@ stdenv.mkDerivation (finalAttrs: {
       ;
     inherit pnpm;
     fetcherVersion = 3;
-    hash = "sha256-/sEHGim4bSlg77qUeOFAPbTjH88gncTXuMcJBABLwdM=";
+    hash = "sha256-ihAm9a7rdldpJiCo3LXS4nfKM+8v+MkF90PhlUozdbs=";
   };
 
   nativeBuildInputs = [
@@ -56,7 +56,10 @@ stdenv.mkDerivation (finalAttrs: {
     runHook preInstall
 
     rm -rf node_modules packages/*/node_modules
-    pnpm install --filter=svelte-language-server... --prod --frozen-lockfile --offline --force --ignore-scripts
+
+    pnpm install --filter=svelte-language-server... --prod --frozen-lockfile --offline \
+      --force --ignore-scripts --config.public-hoist-pattern=svelte
+
     mkdir -p $out/lib/node_modules/svelte-language-server/
     mkdir -p $out/bin
 
@@ -69,6 +72,15 @@ stdenv.mkDerivation (finalAttrs: {
     runHook postInstall
   '';
 
+  doInstallCheck = true;
+  installCheckPhase = ''
+    runHook preInstallCheck
+
+    node -e "require('$out/lib/node_modules/svelte-language-server/packages/language-server')"
+
+    runHook postInstallCheck
+  '';
+
   passthru.updateScript = nix-update-script {
     extraArgs = [
       "--use-github-releases"
