From: "Kenichi Kamiya" <kachick1@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] betterleaks: 1.10.1 -> 2.0.2
Date: Wed, 16 Dec 2026 09:12:30 +0000
Message-ID: <603118.patch.41a31b973f4f@nixpkgs.nixlore.dev>
In-Reply-To: <603118@nixpkgs.nixlore.dev>
References: <603118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603118/commits/41a31b973f4fc7099e0873168e31fbd33b127437
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/betterleaks/betterleaks/compare/v1.10.1...v2.0.2

v2 does not include shell completions for now.
---
 doc/release-notes/rl-2705.section.md    |  2 ++
 pkgs/by-name/be/betterleaks/package.nix | 21 ++++-----------------
 2 files changed, 6 insertions(+), 17 deletions(-)

diff --git a/doc/release-notes/rl-2705.section.md b/doc/release-notes/rl-2705.section.md
index 0325004f6add..3df975992e75 100644
--- a/doc/release-notes/rl-2705.section.md
+++ b/doc/release-notes/rl-2705.section.md
@@ -30,6 +30,8 @@
 
 - `rauthy` has been updated from 0.37 to 0.38, which contains breaking changes. See the [upstream changelog](https://github.com/sebadob/rauthy/releases/tag/v0.38.0) for more details.
 
+- `betterleaks` has been updated from `1.x` to `2.x`, which contains breaking changes. See the [upstream migration guide](https://github.com/betterleaks/betterleaks/blob/v2.0.2/docs/v2_migration.md) for more details.
+
 - `secretive` has been updated from 3.0.4 to 4.0.0, which requires macOS 15 or later. See the [upstream release notes](https://github.com/maxgoedjen/secretive/releases/tag/v4.0.0).
 
 - The `velero` 1.19.0 server skips existing Restic backups during sync and can no longer restore them.
diff --git a/pkgs/by-name/be/betterleaks/package.nix b/pkgs/by-name/be/betterleaks/package.nix
index 186ff26179bf..eaf521dd3a39 100644
--- a/pkgs/by-name/be/betterleaks/package.nix
+++ b/pkgs/by-name/be/betterleaks/package.nix
@@ -1,48 +1,35 @@
 {
   lib,
-  stdenv,
   buildGoModule,
   fetchFromGitHub,
-  installShellFiles,
   nix-update-script,
   versionCheckHook,
 }:
 
 buildGoModule (finalAttrs: {
   pname = "betterleaks";
-  version = "1.10.1";
+  version = "2.0.2";
 
   src = fetchFromGitHub {
     owner = "betterleaks";
     repo = "betterleaks";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-27u8JVp6KRfY9ZFTdN7dSooW4nt6dCDhfjFSU3YKajE=";
+    hash = "sha256-/GzrbuIToZHrLpIkDuvYxSyk0QBS5rYs0PGFGrKrIxo=";
   };
 
-  vendorHash = "sha256-ro62XSWPEXLWxbs2iLZahlcZOaEYCLUZerat0PPtg34=";
+  vendorHash = "sha256-lpno7O9u27gSlCNjkEmPTXsqDKI8Q0/XdFmI0JAk/Ss=";
 
   ldflags = [
     "-s"
-    "-X=github.com/betterleaks/betterleaks/version.Version=${finalAttrs.version}"
+    "-X=github.com/betterleaks/betterleaks/v2/version.Version=${finalAttrs.version}"
   ];
 
   subPackages = [
     "."
   ];
 
-  nativeBuildInputs = [
-    installShellFiles
-  ];
-
   env.CGO_ENABLED = 0;
 
-  postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
-    installShellCompletion --cmd betterleaks \
-      --bash <($out/bin/betterleaks completion bash) \
-      --fish <($out/bin/betterleaks completion fish) \
-      --zsh <($out/bin/betterleaks completion zsh)
-  '';
-
   nativeInstallCheckInputs = [
     versionCheckHook
   ];
