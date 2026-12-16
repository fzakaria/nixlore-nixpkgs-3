From: "Kenichi Kamiya" <kachick1@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] betterleaks: 1.10.1 -> 2.0.3
Date: Wed, 16 Dec 2026 09:12:31 +0000
Message-ID: <603118.patch.495ef1c2fe94@nixpkgs.nixlore.dev>
In-Reply-To: <603118@nixpkgs.nixlore.dev>
References: <603118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603118/commits/495ef1c2fe94f2135b2b540231ea3345b7493537
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/betterleaks/betterleaks/compare/v1.10.1...v2.0.3

v2 does not include shell completions for now.
---
 doc/release-notes/rl-2705.section.md    |  2 ++
 pkgs/by-name/be/betterleaks/package.nix | 21 ++++-----------------
 2 files changed, 6 insertions(+), 17 deletions(-)

diff --git a/doc/release-notes/rl-2705.section.md b/doc/release-notes/rl-2705.section.md
index e6647f7570b8..372b30b6f738 100644
--- a/doc/release-notes/rl-2705.section.md
+++ b/doc/release-notes/rl-2705.section.md
@@ -46,6 +46,8 @@
 
 - `rea` has been updated from 7.1.0 to 7.2.0. The `--filter-output` option now requires decimal slice bounds, and several tools return different result schemas. See the [upstream release notes](https://github.com/morluto/rea/releases/tag/rea-agents-7.2.0) for migration details.
 
+- `betterleaks` has been updated from `1.x` to `2.x`, which contains breaking changes. See the [upstream migration guide](https://github.com/betterleaks/betterleaks/blob/v2.0.3/docs/v2_migration.md) for more details.
+
 - `secretive` has been updated from 3.0.4 to 4.0.0, which requires macOS 15 or later. See the [upstream release notes](https://github.com/maxgoedjen/secretive/releases/tag/v4.0.0).
 
 - `terraform-providers.trozz_pocketid` has been replaced by `terraform-providers.pocket-id_pocketid`, since the provider has migrated to the `pocket-id/pocketid` registry address.
diff --git a/pkgs/by-name/be/betterleaks/package.nix b/pkgs/by-name/be/betterleaks/package.nix
index 1004a8d06162..0740dc71cc16 100644
--- a/pkgs/by-name/be/betterleaks/package.nix
+++ b/pkgs/by-name/be/betterleaks/package.nix
@@ -1,49 +1,36 @@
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
+  version = "2.0.3";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "betterleaks";
     repo = "betterleaks";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-27u8JVp6KRfY9ZFTdN7dSooW4nt6dCDhfjFSU3YKajE=";
+    hash = "sha256-1Y9xWnatnJkayvBwbI9VZcqu8JSJ7GUFty5rz314jYo=";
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
