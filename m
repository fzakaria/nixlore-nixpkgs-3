From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mistral-vibe: 3.2.9 -> 3.2.10
Date: Thu, 31 Dec 2026 11:34:00 +0000
Message-ID: <609792.patch.b9c3b2ec619f@nixpkgs.nixlore.dev>
In-Reply-To: <609792@nixpkgs.nixlore.dev>
References: <609792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609792/commits/b9c3b2ec619f4786d498994a721affe786fc2cc9
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/mistralai/mistral-vibe/compare/v3.2.9...v3.2.10

Changelog: https://github.com/mistralai/mistral-vibe/blob/refs/tags/v3.2.10/CHANGELOG.md
---
 pkgs/by-name/mi/mistral-vibe/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/mi/mistral-vibe/package.nix b/pkgs/by-name/mi/mistral-vibe/package.nix
index d729fbcde793..7320a6f396d3 100644
--- a/pkgs/by-name/mi/mistral-vibe/package.nix
+++ b/pkgs/by-name/mi/mistral-vibe/package.nix
@@ -15,14 +15,14 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "mistral-vibe";
-  version = "3.2.9";
+  version = "3.2.10";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "mistralai";
     repo = "mistral-vibe";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Jr0jh87Kdso+/gOH7TAIJZElKSw5OrUPnJ7IzuLpKIM=";
+    hash = "sha256-LywRbrxjLfwGMMlkB4DF3PfGydkE70CRMIvLgx7l6JA=";
   };
 
   patches = [
@@ -54,7 +54,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
   cargoDeps = rustPlatform.fetchCargoVendor {
     inherit (finalAttrs) pname version src;
     sourceRoot = "${finalAttrs.src.name}/${finalAttrs.cargoRoot}";
-    hash = "sha256-4IjDxmUgBApVgNxYFnYmlKGPWcBqYkn60rkzIH+NWi0=";
+    hash = "sha256-PTvVfzxqYphQGE1dR0BhM/D0MvM3oSL1u5s+Q1fxmAE=";
   };
 
   nativeBuildInputs = [
