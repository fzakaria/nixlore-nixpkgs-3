From: "Thane Gill" <me@thanegill.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] gam: add version check
Date: Wed, 23 Dec 2026 20:52:42 +0000
Message-ID: <606632.patch.d784e4c72115@nixpkgs.nixlore.dev>
In-Reply-To: <606632@nixpkgs.nixlore.dev>
References: <606632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606632/commits/d784e4c72115c9894a28fc58820bf218de19d32a
X-GitHub-Login: thanegill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.6)
---
 pkgs/by-name/ga/gam/package.nix | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/pkgs/by-name/ga/gam/package.nix b/pkgs/by-name/ga/gam/package.nix
index 7d9ef8fa8207..c3a465851a56 100644
--- a/pkgs/by-name/ga/gam/package.nix
+++ b/pkgs/by-name/ga/gam/package.nix
@@ -7,6 +7,8 @@
   nix-update-script,
   _experimental-update-script-combinators,
   cacert,
+  versionCheckHook,
+  writableTmpDirAsHomeHook,
 }:
 
 python3.pkgs.buildPythonApplication (finalAttrs: {
@@ -72,6 +74,15 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
     "export GAMDRIVEDIR=\"$PWD\""
   ];
 
+  nativeCheckInputs = [
+    versionCheckHook
+    writableTmpDirAsHomeHook
+  ];
+
+  # Unlike "version", this also checks that the certificate file exists.
+  versionCheckProgramArg = "help";
+  versionCheckKeepEnvironment = [ "HOME" ];
+
   pythonImportsCheck = [ "gam" ];
 
   # Python project is called gam7
