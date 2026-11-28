From: "Giorgio Gallo" <giorgio.gallo@bitnic.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] watchexec: 2.5.1 -> 2.10.0
Date: Sat, 28 Nov 2026 21:29:40 +0000
Message-ID: <594731.patch.13515312913f@nixpkgs.nixlore.dev>
In-Reply-To: <594731@nixpkgs.nixlore.dev>
References: <594731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594731/commits/13515312913f557674ec4a8025d578e33538f6b3
X-GitHub-Login: giorgiga
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wa/watchexec/package.nix | 29 ++++++++++++++++++++-------
 1 file changed, 22 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/wa/watchexec/package.nix b/pkgs/by-name/wa/watchexec/package.nix
index 0bf91b22f52a..0efd4d92a0f1 100644
--- a/pkgs/by-name/wa/watchexec/package.nix
+++ b/pkgs/by-name/wa/watchexec/package.nix
@@ -5,20 +5,21 @@
   fetchFromGitHub,
   installShellFiles,
   nix-update-script,
+  versionCheckHook,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "watchexec";
-  version = "2.5.1";
+  version = "2.10.0";
 
   src = fetchFromGitHub {
     owner = "watchexec";
     repo = "watchexec";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Dobb+l24nL01od+KET3PGgDzFaYr1LPhkPrbpA3G6y4=";
+    hash = "sha256-gaFi5j5UmJzkNNR06yv9VAh1QPPsKTPXJhra8T1wgJ4=";
   };
 
-  cargoHash = "sha256-ZwF5nNI2ESwgaH129MhcJPlhtmxqwhhQ9W49u9bilRk=";
+  cargoHash = "sha256-mHzXhrJ0s62/CD/+XMmsczNN20X89oUEiQoxuKOy2Fg=";
 
   nativeBuildInputs = [ installShellFiles ];
 
@@ -29,23 +30,37 @@ rustPlatform.buildRustPackage (finalAttrs: {
     ];
   };
 
-  checkFlags = [
-    "--skip=help"
-    "--skip=help_short"
-  ];
+  checkFlags =
+    let
+      # these fail on darwin as of watchexec 2.10.0
+      skip = lib.optionals stdenv.hostPlatform.isDarwin [
+        "sources::fs::backend::tests::native_batch_watches_the_paths_around_a_missing_one"
+        "sources::fs::tests::initial_paths_are_reported_once_before_readiness"
+        "sources::fs::tests::initial_snapshot_precedes_prequeued_ordinary_delivery"
+      ];
+    in
+    map (test: lib.escapeShellArg "--skip=${test}") skip;
 
   postPatch = ''
     rm .cargo/config.toml
   '';
 
+  # Note: `completions/elvish` is also available.
+  #       Remember to check/pkgs/by-name/in/installShellFiles/setup-hook.sh from
+  #       time to time to see if installShellCompletion added elvish support.
   postInstall = ''
     installManPage doc/watchexec.1
     installShellCompletion --cmd watchexec \
       --bash completions/bash \
       --fish completions/fish \
+      --nushell completions/nu \
+      --powershell completions/powershell \
       --zsh completions/zsh
   '';
 
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
   passthru.updateScript = nix-update-script {
     extraArgs = [
       "--version-regex"
