From: "Chris Moultrie" <821688+tebriel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ente-cli: 0.3.0 -> 0.4.10
Date: Thu, 24 Dec 2026 15:15:37 +0000
Message-ID: <606950.patch.9de8c0af5a3b@nixpkgs.nixlore.dev>
In-Reply-To: <606950@nixpkgs.nixlore.dev>
References: <606950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606950/commits/9de8c0af5a3bd42289489a0c7adf3e1564d63aeb
X-GitHub-Login: tebriel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-By: GitHub Copilot:gpt-astra-6.2
---
 doc/release-notes/rl-2705.section.md |   2 +
 pkgs/by-name/en/ente-cli/package.nix | 105 +++++++++++++--------------
 2 files changed, 51 insertions(+), 56 deletions(-)

diff --git a/doc/release-notes/rl-2705.section.md b/doc/release-notes/rl-2705.section.md
index d4a5b9606d4c..fb675c476211 100644
--- a/doc/release-notes/rl-2705.section.md
+++ b/doc/release-notes/rl-2705.section.md
@@ -79,6 +79,8 @@
 
 - `egglog` has been updated from 0.4.0 to 3.0.0, with breaking language changes. See the [upstream changelog](https://github.com/egraphs-good/egglog/blob/v3.0.0/CHANGELOG.md).
 
+- `ente-cli` has been updated to 0.4.10 which changes from the golang cli to rust. Follow the [migration guide](https://ente.com/help/cli/migration) for more details.
+
 - `mautrix-gmessages` has been updated to 26.12, which now builds with goolm by default, and the `withGoolm` argument was removed.
 
 - `suitesparse` no longer builds GraphBLAS, LAGraph and Mongoose. Use `suitesparse-graphblas`, `suitesparse-lagraph` and `mongoose` instead.
diff --git a/pkgs/by-name/en/ente-cli/package.nix b/pkgs/by-name/en/ente-cli/package.nix
index d2b93d1aa623..2e7e58ae3d4d 100644
--- a/pkgs/by-name/en/ente-cli/package.nix
+++ b/pkgs/by-name/en/ente-cli/package.nix
@@ -1,90 +1,83 @@
 {
   lib,
-  buildGoModule,
+  rustPlatform,
   fetchFromGitHub,
   installShellFiles,
   nix-update-script,
+  pkg-config,
+  dbus,
+  aws-lc,
+  sqlcipher,
+  procps,
+  python3,
   stdenv,
   testers,
+  tzdata,
 }:
 
-buildGoModule (finalAttrs: {
+rustPlatform.buildRustPackage (finalAttrs: {
   pname = "ente-cli";
-  version = "0.3.0";
+  version = "0.4.10";
 
   src = fetchFromGitHub {
     owner = "ente";
     repo = "ente";
-    tag = "cli-v${finalAttrs.version}";
-    hash = "sha256-sGix4XmcKDH/jU+lUYaTKRvzfe2vUIsVajjNyFQt/qQ=";
-    sparseCheckout = [ "cli" ];
+    tag = "ente-cli-v${finalAttrs.version}";
+    hash = "sha256-7kCCd6pUqj1Zv+rdPuL1vM/OBS9NgGDrH//wEAe8qS8=";
+    sparseCheckout = [ "rust" ];
   };
 
-  modRoot = "./cli";
-
-  vendorHash = "sha256-uUI0P2uor0UIssVdC5wos2E/3gPgigG7ozBpSKoDKEc=";
-
-  env.CGO_ENABLED = 0;
+  sourceRoot = "${finalAttrs.src.name}/rust";
+  cargoHash = "sha256-/wHVrH2UYInrAQbAAHQBvfjOqfehhOYwyWNVfCG34MI=";
+  cargoBuildFlags = [
+    "-p"
+    "ente-cli"
+  ];
+  cargoTestFlags = [
+    "-p"
+    "ente-cli"
+  ];
 
-  ldflags = [
-    "-s"
-    "-w"
-    "-X main.AppVersion=cli-v${finalAttrs.version}"
+  nativeBuildInputs = [
+    installShellFiles
+    pkg-config
   ];
+  buildInputs = [
+    aws-lc
+    sqlcipher
+  ]
+  ++ lib.optional stdenv.hostPlatform.isLinux dbus;
+  nativeCheckInputs = [ python3 ] ++ lib.optional stdenv.buildPlatform.isLinux procps;
 
-  nativeBuildInputs = [ installShellFiles ];
+  __darwinAllowLocalNetworking = true;
 
-  postInstall = ''
-    mv $out/bin/{cli,ente}
-  ''
-  # running ente results in the following errors:
-  # > mkdir /homeless-shelter: permission denied
-  # > error getting password from keyring: exec: "dbus-launch": executable file not found in $PATH
-  # fix by setting ENTE_CLI_CONFIG_PATH to $TMP and ENTE_CLI_SECRETS_PATH to a non existing path
-  # also guarding with `isLinux` because ENTE_CLI_SECRETS_PATH doesn't help on darwin:
-  # > error setting password in keyring: exit status 195
-  #
-  +
-    lib.optionalString
-      (stdenv.buildPlatform.isLinux && stdenv.buildPlatform.canExecute stdenv.hostPlatform)
-      ''
-        export ENTE_CLI_CONFIG_PATH=$TMP
-        export ENTE_CLI_SECRETS_PATH=$TMP/secrets
+  # Chrono looks up named timezones in hard-coded system directories.
+  postPatch = ''
+    substituteInPlace "$cargoDepsCopy"/*/chrono-*/src/offset/local/{unix.rs,tz_info/timezone.rs} \
+      --replace-fail '"/usr/share/zoneinfo"' '"${tzdata}/share/zoneinfo"'
+  '';
 
-        installShellCompletion --cmd ente \
-          --bash <($out/bin/ente completion bash) \
-          --fish <($out/bin/ente completion fish) \
-          --zsh <($out/bin/ente completion zsh)
-      '';
+  postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
+    installShellCompletion --cmd ente \
+      --bash <($out/bin/ente completion bash) \
+      --fish <($out/bin/ente completion fish) \
+      --zsh <($out/bin/ente completion zsh)
+  '';
 
   passthru = {
-    # only works on linux, see comment above about ENTE_CLI_SECRETS_PATH on darwin
-    tests.version = lib.optionalAttrs stdenv.hostPlatform.isLinux (
-      testers.testVersion {
-        package = finalAttrs.finalPackage;
-        command = ''
-          env ENTE_CLI_CONFIG_PATH=$TMP \
-              ENTE_CLI_SECRETS_PATH=$TMP/secrets \
-              ente version
-        '';
-        version = "Version cli-v${finalAttrs.version}";
-      }
-    );
+    tests.version = testers.testVersion { package = finalAttrs.finalPackage; };
     updateScript = nix-update-script {
       extraArgs = [
         "--version-regex"
-        "cli-(.+)"
+        "ente-cli-v(.+)"
       ];
     };
   };
 
   meta = {
-    description = "CLI client for downloading your data from Ente";
-    longDescription = ''
-      The Ente CLI is a Command Line Utility for exporting data from Ente. It also does a few more things, for example, you can use it to decrypting the export from Ente Auth.
-    '';
-    homepage = "https://github.com/ente/ente/tree/main/cli#readme";
-    changelog = "https://github.com/ente/ente/releases/tag/cli-v${finalAttrs.version}";
+    description = "Command-line client for Ente";
+    homepage = "https://ente.com/help/cli/";
+    changelog = "https://github.com/ente/ente/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.agpl3Only;
     maintainers = with lib.maintainers; [ zi3m5f ];
     mainProgram = "ente";
