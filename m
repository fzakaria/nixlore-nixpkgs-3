From: "2kybe3" <kybe@kybe.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] navidrome-unwrapped: install completions
Date: Wed, 30 Dec 2026 00:42:57 +0000
Message-ID: <609219.patch.f16bb8299f06@nixpkgs.nixlore.dev>
In-Reply-To: <609219@nixpkgs.nixlore.dev>
References: <609219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609219/commits/f16bb8299f068304a21289a60b9b68315beb389c
X-GitHub-Login: kybe236
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/na/navidrome-unwrapped/package.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/by-name/na/navidrome-unwrapped/package.nix b/pkgs/by-name/na/navidrome-unwrapped/package.nix
index 6d2669da58c1..62aae4f48c33 100644
--- a/pkgs/by-name/na/navidrome-unwrapped/package.nix
+++ b/pkgs/by-name/na/navidrome-unwrapped/package.nix
@@ -2,6 +2,7 @@
   buildGo127Module,
   fetchFromGitHub,
   fetchNpmDeps,
+  installShellFiles,
   lib,
   nodejs_24,
   npmHooks,
@@ -41,6 +42,7 @@ buildGo127Module (finalAttrs: {
   };
 
   nativeBuildInputs = [
+    installShellFiles
     nodejs_24
     npmHooks.npmConfigHook
     pkg-config
@@ -86,6 +88,14 @@ buildGo127Module (finalAttrs: {
     "sqlite_fts5"
   ];
 
+  preFixup = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
+    installShellCompletion --cmd navidrome \
+      --bash <($out/bin/navidrome completion bash) \
+      --fish <($out/bin/navidrome completion fish) \
+      --powershell <($out/bin/navidrome completion powershell) \
+      --zsh <($out/bin/navidrome completion zsh)
+  '';
+
   # Required for navidrome without any plugins to launch
   postInstall = ''
     mkdir -p "$out/share/plugins"
