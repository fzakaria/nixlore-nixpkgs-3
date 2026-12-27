From: "Marco Burro" <git@marco.ooo>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] trak: fix build (pythonMetadataCheckPhase)
Date: Sun, 27 Dec 2026 14:28:48 +0000
Message-ID: <608072.patch.af62fb170905@nixpkgs.nixlore.dev>
In-Reply-To: <608072@nixpkgs.nixlore.dev>
References: <608072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608072/commits/af62fb1709054bea27e56d2bf464d0af51197ae6
X-GitHub-Login: buurro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.6)
---
 pkgs/by-name/tr/trak/package.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/tr/trak/package.nix b/pkgs/by-name/tr/trak/package.nix
index dd3b2c53fa42..5135df7f11ae 100644
--- a/pkgs/by-name/tr/trak/package.nix
+++ b/pkgs/by-name/tr/trak/package.nix
@@ -5,7 +5,7 @@
 }:
 
 python3Packages.buildPythonApplication (finalAttrs: {
-  pname = "trak";
+  pname = "trakcli";
   version = "0.0.5";
   pyproject = true;
 
@@ -18,6 +18,8 @@ python3Packages.buildPythonApplication (finalAttrs: {
 
   sourceRoot = "${finalAttrs.src.name}/cli";
 
+  nativeBuildInputs = [ python3Packages.pyprojectVersionPatchHook ];
+
   dependencies = with python3Packages; [
     questionary
     typer
