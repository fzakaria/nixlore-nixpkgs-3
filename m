From: "Thane Gill" <me@thanegill.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] gam: add version check
Date: Wed, 23 Dec 2026 20:52:41 +0000
Message-ID: <606632.patch.89a775648c5d@nixpkgs.nixlore.dev>
In-Reply-To: <606632@nixpkgs.nixlore.dev>
References: <606632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606632/commits/89a775648c5d571f1260722220d085bf7d58199f
X-GitHub-Login: thanegill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.6)
---
 pkgs/by-name/ga/gam/package.nix | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/pkgs/by-name/ga/gam/package.nix b/pkgs/by-name/ga/gam/package.nix
index 258797fbb5d5..4228b9a01959 100644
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
 
   passthru = {
