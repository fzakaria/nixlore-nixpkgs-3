From: "Thane Gill" <me@thanegill.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.panzi-json-logic: use nix-update-script
Date: Thu, 24 Dec 2026 00:32:22 +0000
Message-ID: <606717.patch.25e9b0a80969@nixpkgs.nixlore.dev>
In-Reply-To: <606717@nixpkgs.nixlore.dev>
References: <606717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606717/commits/25e9b0a809696811893972fe116459fa07970ecd
X-GitHub-Login: thanegill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261224003222.stA4zAjhh_ixRScpmQbhOu8xFhVYS6l5IfPMRLqlt3Y@z>

Assisted-by: Claude Code (Claude Opus 5.6)
---
 pkgs/development/python-modules/panzi-json-logic/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/panzi-json-logic/default.nix b/pkgs/development/python-modules/panzi-json-logic/default.nix
index 28a8ee0a38fd..9064d5ea0b3a 100644
--- a/pkgs/development/python-modules/panzi-json-logic/default.nix
+++ b/pkgs/development/python-modules/panzi-json-logic/default.nix
@@ -2,7 +2,7 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
-  gitUpdater,
+  nix-update-script,
   unittestCheckHook,
   setuptools,
 }:
@@ -25,7 +25,7 @@ buildPythonPackage rec {
 
   pythonImportsCheck = [ "json_logic" ];
 
-  passthru.updateScript = gitUpdater { };
+  passthru.updateScript = nix-update-script { };
 
   meta = {
     description = "Pure Python 3 JsonLogic and CertLogic implementation.";
