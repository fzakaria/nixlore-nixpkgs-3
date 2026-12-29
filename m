From: "yasunori0418" <yasunori.kirin0418@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sara: 0.12.9 -> 0.13.0
Date: Tue, 29 Dec 2026 12:10:55 +0000
Message-ID: <608904.patch.f5ff31533ad3@nixpkgs.nixlore.dev>
In-Reply-To: <608904@nixpkgs.nixlore.dev>
References: <608904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608904/commits/f5ff31533ad354b456ed102b197b5cb26d53befc
X-GitHub-Login: yasunori0418
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/cledouarec/sara/blob/sara-cli-v0.13.0/sara-cli/CHANGELOG.md
Assisted-by: Claude Code (Claude Opus 5.6)
---
 doc/release-notes/rl-2705.section.md | 5 +++++
 pkgs/by-name/sa/sara/package.nix     | 6 +++---
 2 files changed, 8 insertions(+), 3 deletions(-)

diff --git a/doc/release-notes/rl-2705.section.md b/doc/release-notes/rl-2705.section.md
index 6089ab7701dc..61a739ef5236 100644
--- a/doc/release-notes/rl-2705.section.md
+++ b/doc/release-notes/rl-2705.section.md
@@ -53,6 +53,11 @@
 
 - `rea` has been updated from 7.1.0 to 7.2.0. The `--filter-output` option now requires decimal slice bounds, and several tools return different result schemas. See the [upstream release notes](https://github.com/morluto/rea/releases/tag/rea-agents-7.2.0) for migration details.
 
+- `sara` has been updated from 0.12.9 to 0.13.0.
+  Use `sara new` instead of `sara init` to create items.
+  `sara init` now creates a starter configuration file.
+  See the [upstream changelog](https://github.com/cledouarec/sara/blob/sara-cli-v0.13.0/sara-cli/CHANGELOG.md) for details.
+
 - `secretive` has been updated from 3.0.4 to 4.0.0, which requires macOS 15 or later. See the [upstream release notes](https://github.com/maxgoedjen/secretive/releases/tag/v4.0.0).
 
 - `terraform-providers.trozz_pocketid` has been replaced by `terraform-providers.pocket-id_pocketid`, since the provider has migrated to the `pocket-id/pocketid` registry address.
diff --git a/pkgs/by-name/sa/sara/package.nix b/pkgs/by-name/sa/sara/package.nix
index 880a128dc810..9bcf3616db71 100644
--- a/pkgs/by-name/sa/sara/package.nix
+++ b/pkgs/by-name/sa/sara/package.nix
@@ -8,7 +8,7 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "sara";
-  version = "0.12.9";
+  version = "0.13.0";
 
   __structuredAttrs = true;
 
@@ -16,10 +16,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "cledouarec";
     repo = "sara";
     tag = "sara-cli-v${finalAttrs.version}";
-    hash = "sha256-O6lipnEPIvrYdneT6OMOf2ZytacuOj/KuxmhY/U+xMM=";
+    hash = "sha256-Z5ucnqeRafS1TI14TsHdlOacjNfoCJb9grycTwH+BVM=";
   };
 
-  cargoHash = "sha256-vgEBIHyxQp76BGLpQbXd7R7H/bufW2mjmMMBp8LhB/Q=";
+  cargoHash = "sha256-HvCpRWjwWQExu2K2yZMHJ79PHVxVG1cD2C8yuK8kV0o=";
 
   # The CLI integration tests shell out to `git` to build fixture repositories.
   nativeCheckInputs = [ git ];
