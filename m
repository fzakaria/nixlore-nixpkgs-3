From: "2kybe3" <kybe@kybe.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] lazygit: add shell completions
Date: Fri, 01 Jan 2027 22:33:32 +0000
Message-ID: <610329.patch.25b5ea3906d6@nixpkgs.nixlore.dev>
In-Reply-To: <610329@nixpkgs.nixlore.dev>
References: <610329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610329/commits/25b5ea3906d6bd8dc11c28c36604770d3056f0e0
X-GitHub-Login: kybe236
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/la/lazygit/package.nix | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/pkgs/by-name/la/lazygit/package.nix b/pkgs/by-name/la/lazygit/package.nix
index 752c8aa2d8d5..623535a064c5 100644
--- a/pkgs/by-name/la/lazygit/package.nix
+++ b/pkgs/by-name/la/lazygit/package.nix
@@ -5,6 +5,8 @@
   lazygit,
   testers,
   nix-update-script,
+  stdenv,
+  installShellFiles,
 }:
 buildGoModule (finalAttrs: {
   pname = "lazygit";
@@ -25,6 +27,17 @@ buildGoModule (finalAttrs: {
     "-X main.buildSource=nix"
   ];
 
+  nativeBuildInputs = [
+    installShellFiles
+  ];
+
+  postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
+    installShellCompletion --cmd lazygit \
+      --bash <($out/bin/lazygit completion bash) \
+      --fish <($out/bin/lazygit completion fish) \
+      --zsh <($out/bin/lazygit completion zsh)
+  '';
+
   passthru = {
     tests.version = testers.testVersion { package = lazygit; };
 
