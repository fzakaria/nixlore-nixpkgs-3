From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.policy-sentry: 0.16.0 -> 0.17.0
Date: Mon, 14 Dec 2026 20:27:55 +0000
Message-ID: <602471.patch.351df86f7d4f@nixpkgs.nixlore.dev>
In-Reply-To: <602471@nixpkgs.nixlore.dev>
References: <602471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602471/commits/351df86f7d4f698b4a4d5b065162ca685181a481
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/salesforce/policy_sentry/releases/tag/0.17.0
---
 pkgs/development/python-modules/policy-sentry/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/policy-sentry/default.nix b/pkgs/development/python-modules/policy-sentry/default.nix
index 81dcb91ce877..e6436dd47813 100644
--- a/pkgs/development/python-modules/policy-sentry/default.nix
+++ b/pkgs/development/python-modules/policy-sentry/default.nix
@@ -5,7 +5,7 @@
   click,
   fetchFromGitHub,
   hatchling,
-  orjson,
+  meteorjson,
   pyprojectVersionPatchHook,
   pytestCheckHook,
   pyyaml,
@@ -15,14 +15,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "policy-sentry";
-  version = "0.16.0";
+  version = "0.17.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "salesforce";
     repo = "policy_sentry";
     tag = finalAttrs.version;
-    hash = "sha256-oR8/hrntE4XzZHdbde+NoKWdsLs9jJ3RLIv8YsoDFt4=";
+    hash = "sha256-Jr5kTePbXFYMWswiOjHIwDzh6KExAXnIJZHTm6AsuHE=";
   };
 
   pythonRelaxDeps = [ "beautifulsoup4" ];
@@ -34,7 +34,7 @@ buildPythonPackage (finalAttrs: {
   dependencies = [
     beautifulsoup4
     click
-    orjson
+    meteorjson
     pyyaml
     requests
     schema
