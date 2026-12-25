From: "Oleksii Filonenko" <github@brightone.cloud>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] communique: 1.3.5 -> 1.11.0
Date: Fri, 25 Dec 2026 15:47:03 +0000
Message-ID: <607265.patch.f5b23c8026b8@nixpkgs.nixlore.dev>
In-Reply-To: <607265@nixpkgs.nixlore.dev>
References: <607265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607265/commits/f5b23c8026b82c349cc3d31b21b6a9d286279c7a
X-GitHub-Login: Br1ght0ne
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/jdx/communique/compare/v1.3.5...v1.11.0

Changelog: https://github.com/jdx/communique/blob/v1.11.0/CHANGELOG.md
---
 pkgs/by-name/co/communique/package.nix | 11 ++++++++---
 1 file changed, 8 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/co/communique/package.nix b/pkgs/by-name/co/communique/package.nix
index 2a025641f2ee..41f9b8644a30 100644
--- a/pkgs/by-name/co/communique/package.nix
+++ b/pkgs/by-name/co/communique/package.nix
@@ -13,17 +13,17 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "communique";
-  version = "1.3.5";
+  version = "1.11.0";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "jdx";
     repo = "communique";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-qkrKyAlkqWU0nQmxRYr3HI670w9SfbEY0m/eX8gBrvk=";
+    hash = "sha256-vzyo0NOd23DjRFhu52OUDATNLui0n6aXs95BfG2EwJI=";
   };
 
-  cargoHash = "sha256-SW1AKnvzVLkiYnCoiEdZKfWw89y7VbFFRhoGxvIPGG8=";
+  cargoHash = "sha256-E+tKgwikFXlQ/sO2Klj2xFbwhBzs9DNL7+2atupZiz4=";
 
   nativeBuildInputs = [ pkg-config ];
 
@@ -37,6 +37,11 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   __darwinAllowLocalNetworking = true;
 
+  # requires a git repo
+  checkFlags = [
+    "--skip=generate::tests::test_run_rejects_head_github_release_before_context"
+  ];
+
   doInstallCheck = true;
   nativeInstallCheckInputs = [ versionCheckHook ];
 
