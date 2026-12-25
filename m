From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mistral-vibe: 3.2.7 -> 3.2.9
Date: Fri, 25 Dec 2026 20:43:44 +0000
Message-ID: <607375.patch.480be6115d96@nixpkgs.nixlore.dev>
In-Reply-To: <607375@nixpkgs.nixlore.dev>
References: <607375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607375/commits/480be6115d964045baac3e29b954de147c787ce9
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/mistralai/mistral-vibe/compare/v3.2.7...v3.2.9

Changelog: https://github.com/mistralai/mistral-vibe/blob/refs/tags/v3.2.9/CHANGELOG.md
---
 pkgs/by-name/mi/mistral-vibe/package.nix                      | 4 ++--
 pkgs/by-name/mi/mistral-vibe/vibe-rs.nix                      | 2 +-
 .../python-modules/mistralai-vibe-harness/default.nix         | 4 ++--
 3 files changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/mi/mistral-vibe/package.nix b/pkgs/by-name/mi/mistral-vibe/package.nix
index 6f997c80ce96..1b20c2e8928a 100644
--- a/pkgs/by-name/mi/mistral-vibe/package.nix
+++ b/pkgs/by-name/mi/mistral-vibe/package.nix
@@ -15,14 +15,14 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "mistral-vibe";
-  version = "3.2.7";
+  version = "3.2.9";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "mistralai";
     repo = "mistral-vibe";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-rraFrAqBwbtKldgseTV3F/VSdCgjoGI8NeGIPeqNYhU=";
+    hash = "sha256-Jr0jh87Kdso+/gOH7TAIJZElKSw5OrUPnJ7IzuLpKIM=";
   };
 
   patches = [
diff --git a/pkgs/by-name/mi/mistral-vibe/vibe-rs.nix b/pkgs/by-name/mi/mistral-vibe/vibe-rs.nix
index bd22c2fbadf5..1e899baee962 100644
--- a/pkgs/by-name/mi/mistral-vibe/vibe-rs.nix
+++ b/pkgs/by-name/mi/mistral-vibe/vibe-rs.nix
@@ -24,7 +24,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   sourceRoot = "${finalAttrs.src.name}/vibe/cli-rust";
 
-  cargoHash = "sha256-pfmkeQnKLT1oNUpX3vuro0Q8ONPMzFVS5FNspbnl7V8=";
+  cargoHash = "sha256-Yfvq74Xeda08jp0lTEZfbfipb3YXAJQPI5pisFSuQCg=";
 
   nativeBuildInputs = [
     pkg-config
diff --git a/pkgs/development/python-modules/mistralai-vibe-harness/default.nix b/pkgs/development/python-modules/mistralai-vibe-harness/default.nix
index 4c29e95556c4..f8b6dcb64166 100644
--- a/pkgs/development/python-modules/mistralai-vibe-harness/default.nix
+++ b/pkgs/development/python-modules/mistralai-vibe-harness/default.nix
@@ -18,14 +18,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "mistralai-vibe-harness";
-  version = "0.1.49";
+  version = "0.1.53";
   pyproject = true;
 
   # The source lives in a private monorepo, only the sdist is published
   src = fetchPypi {
     pname = "mistralai_vibe_harness";
     inherit (finalAttrs) version;
-    hash = "sha256-KyEOjp0iOdSNENaJbXGCLtZO63QZ73kUHFBZNEoIkk0=";
+    hash = "sha256-UPwYr5eSTfjjfyJpUWfFabW1w40lT25dkWag9T/dza0=";
   };
 
   cargoRoot = "harness/core";
