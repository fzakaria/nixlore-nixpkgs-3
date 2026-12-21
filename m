From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 094/100] rerun: 0.46.1 -> 0.47.0
Date: Mon, 21 Dec 2026 21:35:16 +0000
Message-ID: <605724.patch.f483241db2a6@nixpkgs.nixlore.dev>
In-Reply-To: <605724@nixpkgs.nixlore.dev>
References: <605724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605724/commits/f483241db2a6c2ccd74b67290ac61df11f773c59
X-GitHub-Login: lorenzleutgeb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/rerun-io/rerun/compare/0.46.1...0.47.0

Changelog: https://github.com/rerun-io/rerun/blob/0.47.0/CHANGELOG.md
---
 pkgs/by-name/re/rerun/package.nix                          | 6 +++---
 pkgs/development/python-modules/rerun-notebook/default.nix | 2 +-
 pkgs/development/python-modules/rerun-sdk/default.nix      | 2 ++
 3 files changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/re/rerun/package.nix b/pkgs/by-name/re/rerun/package.nix
index 3bb114c0dbe9..40e566f4cf3d 100644
--- a/pkgs/by-name/re/rerun/package.nix
+++ b/pkgs/by-name/re/rerun/package.nix
@@ -43,7 +43,7 @@
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "rerun";
-  version = "0.46.1";
+  version = "0.47.0";
 
   __structuredAttrs = true;
 
@@ -56,7 +56,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "rerun-io";
     repo = "rerun";
     tag = finalAttrs.version;
-    hash = "sha256-c9/7GxmuBBW0BO7GBG5EsknGS0cOl4O6rTL5zvIyPzo=";
+    hash = "sha256-AY7INbVQh2LyblPUBrT5DXRshXbG8sRnmlTKmgpzGLg=";
   };
 
   postPatch =
@@ -76,7 +76,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
           'f"--config={WORKSPACE_ROOT / '"'"'.cargo/config.toml'"'"'}",'
     '';
 
-  cargoHash = "sha256-lzypf7iF16ohHzyfgJpfvi7EP0jBGZEyrbV+S0y7Cuo=";
+  cargoHash = "sha256-zYD8zeIfUZ1je1xJiVLex7M/ozLQdnn5pmVXxC/dCZE=";
 
   cargoBuildFlags = [
     "--package"
diff --git a/pkgs/development/python-modules/rerun-notebook/default.nix b/pkgs/development/python-modules/rerun-notebook/default.nix
index 730ed373d7df..ea3dc38dc81e 100644
--- a/pkgs/development/python-modules/rerun-notebook/default.nix
+++ b/pkgs/development/python-modules/rerun-notebook/default.nix
@@ -21,7 +21,7 @@ buildPythonPackage (finalAttrs: {
     inherit (finalAttrs) version;
     format = "wheel";
     python = "py2.py3";
-    hash = "sha256-/IDa2pJxOZnOU5q/v2EbF9KSh33CTUNmj8rd6OrrKPE=";
+    hash = "sha256-Hw3XIcFGjL14k/aPVZOiKPHAbrRqTlJbnmCE4fD1KH0=";
   };
 
   pythonRelaxDeps = [
diff --git a/pkgs/development/python-modules/rerun-sdk/default.nix b/pkgs/development/python-modules/rerun-sdk/default.nix
index 594d2e4b6083..f798b5cb931f 100644
--- a/pkgs/development/python-modules/rerun-sdk/default.nix
+++ b/pkgs/development/python-modules/rerun-sdk/default.nix
@@ -22,6 +22,7 @@
   gitMinimal,
   inline-snapshot,
   polars,
+  pytest-xdist,
   pytestCheckHook,
   rerun-notebook,
   semver,
@@ -112,6 +113,7 @@ buildPythonPackage {
     gitMinimal
     inline-snapshot
     polars
+    pytest-xdist
     pytestCheckHook
     rerun-notebook
     semver
