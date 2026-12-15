From: "kpbaks" <kristoffer.pbs@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] kafkactl: install shell completion
Date: Tue, 15 Dec 2026 13:01:46 +0000
Message-ID: <602765.patch.8106dd507d72@nixpkgs.nixlore.dev>
In-Reply-To: <602765@nixpkgs.nixlore.dev>
References: <602765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602765/commits/8106dd507d724e630f79ab7b19951a0cff9dad96
X-GitHub-Login: kpbaks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ka/kafkactl/package.nix | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/pkgs/by-name/ka/kafkactl/package.nix b/pkgs/by-name/ka/kafkactl/package.nix
index 2d8e882b1cd9..4f0e52a1c331 100644
--- a/pkgs/by-name/ka/kafkactl/package.nix
+++ b/pkgs/by-name/ka/kafkactl/package.nix
@@ -1,9 +1,11 @@
 {
   lib,
+  stdenv,
   buildGo127Module,
   fetchFromGitHub,
   versionCheckHook,
   nix-update-script,
+  installShellFiles,
 }:
 
 buildGo127Module (finalAttrs: {
@@ -40,6 +42,17 @@ buildGo127Module (finalAttrs: {
 
   passthru.updateScript = nix-update-script { };
 
+  nativeBuildInputs = [
+    installShellFiles
+  ];
+
+  postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
+    installShellCompletion --cmd kafkactl \
+      --bash <($out/bin/kafkactl completion bash) \
+      --fish <($out/bin/kafkactl completion fish) \
+      --zsh <($out/bin/kafkactl completion zsh)
+  '';
+
   meta = {
     homepage = "https://github.com/deviceinsight/kafkactl";
     changelog = "https://github.com/deviceinsight/kafkactl/blob/v${finalAttrs.version}/CHANGELOG.md";
