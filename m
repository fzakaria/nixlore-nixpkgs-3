From: "Paul Meyer" <katexochen0@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] garm: 0.2.1 -> 0.2.2
Date: Sun, 27 Dec 2026 18:17:00 +0000
Message-ID: <608155.patch.31c8cc4fb681@nixpkgs.nixlore.dev>
In-Reply-To: <608155@nixpkgs.nixlore.dev>
References: <608155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608155/commits/31c8cc4fb6810b09e0c2cfdfec182d6dbf0c41a5
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../services/continuous-integration/garm.nix   |  2 +-
 pkgs/by-name/ga/garm/package.nix               | 18 ++++++++++++------
 2 files changed, 13 insertions(+), 7 deletions(-)

diff --git a/nixos/modules/services/continuous-integration/garm.nix b/nixos/modules/services/continuous-integration/garm.nix
index fc7d4c75f5ed..dc37fa36a15e 100644
--- a/nixos/modules/services/continuous-integration/garm.nix
+++ b/nixos/modules/services/continuous-integration/garm.nix
@@ -165,7 +165,7 @@ in
         ''
       ) secretPaths;
       serviceConfig = {
-        ExecStart = "${lib.getExe cfg.package} -config %t/garm/config.toml";
+        ExecStart = "${lib.getExe cfg.package} --config %t/garm/config.toml";
         DynamicUser = true;
         StateDirectory = "garm";
         RuntimeDirectory = "garm";
diff --git a/pkgs/by-name/ga/garm/package.nix b/pkgs/by-name/ga/garm/package.nix
index cca603b17c66..e1cdef2e876a 100644
--- a/pkgs/by-name/ga/garm/package.nix
+++ b/pkgs/by-name/ga/garm/package.nix
@@ -8,18 +8,19 @@
   npm-lockfile-fix,
   stdenv,
   nixosTests,
+  versionCheckHook,
 }:
 
 buildGoModule (finalAttrs: {
   pname = "garm";
-  version = "0.2.1";
+  version = "0.2.2";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "cloudbase";
     repo = "garm";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-UAyS01NrvmTHWo603ICbsyxHpqWyLqPf8kppVrtwQPI=";
+    hash = "sha256-vkYwkrOTcaUSqyjzKtTaTGAqKRuiud4ddDiAmewd3UU=";
     # Add missing hashes to the lockfile, required by fetchNpmDeps.
     postFetch = ''
       ${lib.getExe npm-lockfile-fix} $out/webapp/package-lock.json
@@ -46,18 +47,23 @@ buildGoModule (finalAttrs: {
 
   postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
     export HOME=$(mktemp -d)
-    for shell in bash fish zsh; do
-      $out/bin/garm-cli completion $shell > "garm-cli.$shell"
+    for cmd in garm garm-cli; do
+      for shell in bash fish zsh; do
+        $out/bin/$cmd completion $shell > "$cmd.$shell"
+      done
+      installShellCompletion --cmd $cmd $cmd.{bash,fish,zsh}
     done
-    installShellCompletion --cmd garm-cli garm-cli.{bash,fish,zsh}
   '';
 
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+
   passthru = {
     webapp = buildNpmPackage {
       pname = "garm-webapp";
       inherit (finalAttrs) version;
       src = "${finalAttrs.src}/webapp";
-      npmDepsHash = "sha256-tWMkfK4k+kOv0OEyxNkxNln08fXEyQdNmpetKm55wFE=";
+      npmDepsHash = "sha256-6gB1pPiwv6X/95OxKUbQcfvsC6tqBYKSwXYHvnrL+bo=";
       installPhase = ''
         runHook preInstall
         cp -r build $out
