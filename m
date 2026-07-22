From: "Robin Weber" <weber@b1-systems.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/9] _3code: use versionCheckHook
Date: Wed, 22 Jul 2026 20:45:14 +0000
Message-ID: <544676.patch.0c9ebb694ddb@nixpkgs.nixlore.dev>
In-Reply-To: <544676@nixpkgs.nixlore.dev>
References: <544676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544676/commits/0c9ebb694ddbba7959d285db221e8768ffe8765f
X-GitHub-Login: rvveber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260722204514.Le430edwxv2SjCbea6Pmrn_gT11t3EvJbTGHZyArf68@z>

Replace the separate testers.testVersion derivation with the standard
installation check hook. A successful package build now verifies that
the installed 3code executable reports the expected version.

Verified with a sandboxed x86_64-linux build and an empty runtime
environment.

Assisted-by: Codex (GPT-6)
---
 pkgs/by-name/_3/_3code/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/_3/_3code/package.nix b/pkgs/by-name/_3/_3code/package.nix
index a05775555857..e93fb986be75 100644
--- a/pkgs/by-name/_3/_3code/package.nix
+++ b/pkgs/by-name/_3/_3code/package.nix
@@ -5,7 +5,7 @@
   fetchFromGitHub,
   makeWrapper,
   openssl,
-  testers,
+  versionCheckHook,
 }:
 
 buildNimPackage (finalAttrs: {
@@ -43,9 +43,9 @@ buildNimPackage (finalAttrs: {
       --prefix LD_LIBRARY_PATH : ${lib.makeLibraryPath [ dbus ]}
   '';
 
-  passthru.tests.version = testers.testVersion {
-    package = finalAttrs.finalPackage;
-  };
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+  versionCheckProgramArg = "--version";
 
   meta = {
     description = "Economical coding agent for OpenAI-compatible endpoints";
