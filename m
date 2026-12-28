From: "Giacomo Di Clerico" <giacomodiclerico@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] angr-management: 10.0.8 -> 10.0.10
Date: Mon, 28 Dec 2026 11:41:47 +0000
Message-ID: <608430.patch.66ffff0d9e28@nixpkgs.nixlore.dev>
In-Reply-To: <608430@nixpkgs.nixlore.dev>
References: <608430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608430/commits/66ffff0d9e2809a384a3ab311a784681e75a06a0
X-GitHub-Login: MishowHD
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/angr/angr-management/compare/v10.0.8...v10.0.10
Changelog: https://github.com/angr/angr-management/releases/tag/v10.0.10
---
 pkgs/by-name/an/angr-management/package.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/an/angr-management/package.nix b/pkgs/by-name/an/angr-management/package.nix
index 23fb40300be9..597596fa7af4 100644
--- a/pkgs/by-name/an/angr-management/package.nix
+++ b/pkgs/by-name/an/angr-management/package.nix
@@ -12,14 +12,14 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
   pname = "angr-management";
   # Keep angr-management, angr, archinfo, cle, and pyvex in sync.
   # nixpkgs-update: no auto update
-  version = "10.0.8";
+  version = "10.0.10";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "angr";
     repo = "angr-management";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-ynZsGZxyHdIzq4wLwHzmnSNNkOm6SyFvskZF78ITkqM=";
+    hash = "sha256-Py+E/IB7ShypJNFs+XGoS3AQGN3f6hemVs+ZLlS9oN8=";
   };
 
   pythonRelaxDeps = [
@@ -107,6 +107,7 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
     maintainers = with lib.maintainers; [
       connornelson
       scoder12
+      MishowHD
     ];
     mainProgram = "angr-management";
     platforms = lib.platforms.linux;
