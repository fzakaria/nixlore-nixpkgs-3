From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] md-tui: 0.11.2 -> 0.12.0
Date: Sun, 20 Dec 2026 16:09:28 +0000
Message-ID: <605108.patch.17ceba03d8a1@nixpkgs.nixlore.dev>
In-Reply-To: <605108@nixpkgs.nixlore.dev>
References: <605108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605108/commits/17ceba03d8a1329d4148ea9dd259d25e731c2283
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/henriklovhaug/md-tui/compare/v0.11.2...v0.12.0

Changelog: https://github.com/henriklovhaug/md-tui/blob/v0.12.0/CHANGELOG.md
---
 pkgs/by-name/md/md-tui/package.nix | 19 +++++++++++++++----
 1 file changed, 15 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/md/md-tui/package.nix b/pkgs/by-name/md/md-tui/package.nix
index ccbcaa70bdf3..d0410159c5cb 100644
--- a/pkgs/by-name/md/md-tui/package.nix
+++ b/pkgs/by-name/md/md-tui/package.nix
@@ -3,12 +3,14 @@
   rustPlatform,
   fetchFromGitHub,
   pkg-config,
+  aws-lc,
+  versionCheckHook,
   nix-update-script,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "md-tui";
-  version = "0.11.2";
+  version = "0.12.0";
 
   __structuredAttrs = true;
 
@@ -16,13 +18,22 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "henriklovhaug";
     repo = "md-tui";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-e3uCPElgcBtlM0ZBynm38h1hlyCiunHKlvdBFxH3KF8=";
+    hash = "sha256-SXSsMdOkSQZYJEfdNWkXvwP3U6+GpfHF6TX29hqsc8M=";
   };
 
-  cargoHash = "sha256-zQm8B8HH+a87YsBd+aSlqX4G8VmwutxJDLj3em1poGI=";
+  cargoHash = "sha256-TvBWJKbz/a0xim9SKeavZ8D24CmhQ6cm5svu9hDlVGM=";
 
   nativeBuildInputs = [ pkg-config ];
 
+  buildInputs = [
+    aws-lc
+  ];
+
+  nativeInstallCheckInputs = [
+    versionCheckHook
+  ];
+  doInstallCheck = true;
+
   passthru = {
     updateScript = nix-update-script { };
   };
@@ -30,7 +41,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   meta = {
     description = "Markdown renderer in the terminal";
     homepage = "https://github.com/henriklovhaug/md-tui";
-    changelog = "https://github.com/henriklovhaug/md-tui/blob/${finalAttrs.src.tag}/CHANGELOG.md";
+    changelog = "https://github.com/henriklovhaug/md-tui/blob/${finalAttrs.src.rev}/CHANGELOG.md";
     license = lib.licenses.agpl3Only;
     maintainers = with lib.maintainers; [
       GaetanLepage
