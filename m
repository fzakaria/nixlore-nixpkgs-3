From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mistral-vibe: 3.2.9 -> 3.2.10
Date: Thu, 31 Dec 2026 11:34:00 +0000
Message-ID: <609792.patch.bb8eb811d864@nixpkgs.nixlore.dev>
In-Reply-To: <609792@nixpkgs.nixlore.dev>
References: <609792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609792/commits/bb8eb811d864bb86737b3669db12afa2338ebb10
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/mistralai/mistral-vibe/compare/v3.2.9...v3.2.10

Changelog: https://github.com/mistralai/mistral-vibe/blob/refs/tags/v3.2.10/CHANGELOG.md
---
 pkgs/by-name/mi/mistral-vibe/package.nix               |  6 +++---
 pkgs/by-name/mi/mistral-vibe/vibe-rs.nix               |  2 +-
 .../python-modules/agent-client-protocol/default.nix   | 10 ++++++++--
 .../python-modules/mistralai-vibe-harness/default.nix  |  6 +++---
 4 files changed, 15 insertions(+), 9 deletions(-)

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
diff --git a/pkgs/by-name/mi/mistral-vibe/vibe-rs.nix b/pkgs/by-name/mi/mistral-vibe/vibe-rs.nix
index 1e899baee962..6d9c982df60a 100644
--- a/pkgs/by-name/mi/mistral-vibe/vibe-rs.nix
+++ b/pkgs/by-name/mi/mistral-vibe/vibe-rs.nix
@@ -24,7 +24,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   sourceRoot = "${finalAttrs.src.name}/vibe/cli-rust";
 
-  cargoHash = "sha256-Yfvq74Xeda08jp0lTEZfbfipb3YXAJQPI5pisFSuQCg=";
+  cargoHash = "sha256-KLyc24mVgwNKx7nCS/sZpg/PgBWNLDg5UDrn++LS5tg=";
 
   nativeBuildInputs = [
     pkg-config
diff --git a/pkgs/development/python-modules/agent-client-protocol/default.nix b/pkgs/development/python-modules/agent-client-protocol/default.nix
index d25a7e8ffd02..c24b869c1854 100644
--- a/pkgs/development/python-modules/agent-client-protocol/default.nix
+++ b/pkgs/development/python-modules/agent-client-protocol/default.nix
@@ -25,14 +25,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "agent-client-protocol";
-  version = "1.0.0";
+  version = "1.1.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "agentclientprotocol";
     repo = "python-sdk";
     tag = finalAttrs.version;
-    hash = "sha256-p7Q796nFjuutBb6/cfJ799vTJU2LSbDq/8CNdbnFX9E=";
+    hash = "sha256-meQGC6a4CQDMZGm4DEurRUFKyFy+ipCY42aecOpvIyQ=";
   };
 
   build-system = [
@@ -45,6 +45,12 @@ buildPythonPackage (finalAttrs: {
       --replace-fail \
         'version = "0.12.1"' \
         'version = "${finalAttrs.version}"'
+
+    # Keep the Nix dependencies available to subprocesses as well as the source tree
+    substituteInPlace tests/test_reentrant_shutdown.py \
+      --replace-fail \
+        '"PYTHONPATH": str(Path(__file__).resolve().parents[1] / "src")' \
+        '"PYTHONPATH": os.pathsep.join([str(Path(__file__).resolve().parents[1] / "src"), os.environ.get("PYTHONPATH", "")])'
   '';
 
   dependencies = [
diff --git a/pkgs/development/python-modules/mistralai-vibe-harness/default.nix b/pkgs/development/python-modules/mistralai-vibe-harness/default.nix
index f8b6dcb64166..018d6e61ac0e 100644
--- a/pkgs/development/python-modules/mistralai-vibe-harness/default.nix
+++ b/pkgs/development/python-modules/mistralai-vibe-harness/default.nix
@@ -18,21 +18,21 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "mistralai-vibe-harness";
-  version = "0.1.53";
+  version = "0.1.55";
   pyproject = true;
 
   # The source lives in a private monorepo, only the sdist is published
   src = fetchPypi {
     pname = "mistralai_vibe_harness";
     inherit (finalAttrs) version;
-    hash = "sha256-UPwYr5eSTfjjfyJpUWfFabW1w40lT25dkWag9T/dza0=";
+    hash = "sha256-5xJJIj4TPx/i/FtgFX9ThqZ7N2uhMi/Em6nmdlN9rwg=";
   };
 
   cargoRoot = "harness/core";
   cargoDeps = rustPlatform.fetchCargoVendor {
     inherit (finalAttrs) pname version src;
     sourceRoot = "mistralai_vibe_harness-${finalAttrs.version}/${finalAttrs.cargoRoot}";
-    hash = "sha256-4IjDxmUgBApVgNxYFnYmlKGPWcBqYkn60rkzIH+NWi0=";
+    hash = "sha256-PTvVfzxqYphQGE1dR0BhM/D0MvM3oSL1u5s+Q1fxmAE=";
   };
 
   nativeBuildInputs = [
