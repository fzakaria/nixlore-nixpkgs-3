From: "dfjay" <mail@dfjay.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] docker-compose-language-service: 0.2.0 -> 1.0.0
Date: Tue, 15 Dec 2026 21:56:13 +0000
Message-ID: <602971.patch.7ba078f6225a@nixpkgs.nixlore.dev>
In-Reply-To: <602971@nixpkgs.nixlore.dev>
References: <602971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602971/commits/7ba078f6225a114480a57e07ce9f13031435c4f5
X-GitHub-Login: dfjay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Pi (GPT-6.3 Astra)
---
 .../package.nix                               | 78 ++++++++++++++++---
 1 file changed, 68 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/do/docker-compose-language-service/package.nix b/pkgs/by-name/do/docker-compose-language-service/package.nix
index d01d9991b545..1ea8eab1eabc 100644
--- a/pkgs/by-name/do/docker-compose-language-service/package.nix
+++ b/pkgs/by-name/do/docker-compose-language-service/package.nix
@@ -1,28 +1,86 @@
 {
   lib,
-  buildNpmPackage,
+  stdenvNoCC,
   fetchFromGitHub,
+  fetchPnpmDeps,
+  pnpmConfigHook,
+  pnpm_11,
+  nodejs,
+  esbuild,
+  nix-update-script,
 }:
 
-buildNpmPackage rec {
+stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "docker-compose-language-service";
-  version = "0.2.0";
+  version = "1.0.0";
 
   src = fetchFromGitHub {
     owner = "microsoft";
-    repo = "compose-language-service";
-    rev = "v${version}";
-    hash = "sha256-UBnABi7DMKrAFkRA8H6us/Oq4yM0mJ+kwOm0Rt8XnGw=";
+    repo = "vscode-containers";
+    tag = "microsoft-compose-language-service-v${finalAttrs.version}";
+    hash = "sha256-wZB5PJARQXdSrZnGmRrgFFr/Toz9J2TyKdHgZUtA5Ug=";
   };
 
-  npmDepsHash = "sha256-G1X9WrnwN6wM9S76PsGrPTmmiMBUKu4T2Al3HH3Wo+w=";
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  pnpmWorkspaces = [ "@microsoft/compose-language-service" ];
+  pnpmInstallFlags = [ "--prod" ];
+
+  pnpmDeps = fetchPnpmDeps {
+    inherit (finalAttrs)
+      pname
+      version
+      src
+      pnpmWorkspaces
+      pnpmInstallFlags
+      ;
+    pnpm = pnpm_11;
+    fetcherVersion = 5;
+    hash = "sha256-4TboHfckzF+5/YKUFYnhMF6xiNmaJTrxUlQLOrkCAqs=";
+  };
+
+  nativeBuildInputs = [
+    nodejs
+    pnpm_11
+    pnpmConfigHook
+    esbuild
+  ];
+
+  buildPhase = ''
+    runHook preBuild
+
+    esbuild packages/compose-language-service/src/server.ts \
+      --bundle --platform=node \
+      --banner:js='#!${lib.getExe nodejs}' \
+      --outfile=docker-compose-langserver
+
+    runHook postBuild
+  '';
+
+  installPhase = ''
+    runHook preInstall
+    install -Dm755 docker-compose-langserver $out/bin/docker-compose-langserver
+    runHook postInstall
+  '';
+
+  passthru.updateScript = nix-update-script {
+    extraArgs = [
+      "--use-github-releases"
+      # Microsoft's npm release pipeline marks GitHub releases as prereleases.
+      "--version=unstable"
+      "--version-regex"
+      "^microsoft-compose-language-service-v([0-9]+[.][0-9]+[.][0-9]+)$"
+    ];
+  };
 
   meta = {
     description = "Language service for Docker Compose documents";
-    homepage = "https://github.com/microsoft/compose-language-service";
-    changelog = "https://github.com/microsoft/compose-language-service/releases/tag/v${version}";
+    homepage = "https://github.com/microsoft/vscode-containers/tree/main/packages/compose-language-service";
+    changelog = "https://github.com/microsoft/vscode-containers/blob/${finalAttrs.src.tag}/packages/compose-language-service/CHANGELOG.md";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ natsukium ];
     mainProgram = "docker-compose-langserver";
+    platforms = nodejs.meta.platforms;
   };
-}
+})
