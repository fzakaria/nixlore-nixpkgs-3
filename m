From: "liberodark" <liberodark@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.crewai-{core,cli}: 1.15.45 -> 1.15.52
Date: Mon, 14 Dec 2026 13:51:24 +0000
Message-ID: <602330.patch.9ae3b5558c87@nixpkgs.nixlore.dev>
In-Reply-To: <602330@nixpkgs.nixlore.dev>
References: <602330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602330/commits/9ae3b5558c87136251dd375aeccfd00e55699264
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/crewai-cli/default.nix  | 2 +-
 pkgs/development/python-modules/crewai-core/default.nix | 4 ++--
 pkgs/development/python-modules/crewai/default.nix      | 2 +-
 3 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/crewai-cli/default.nix b/pkgs/development/python-modules/crewai-cli/default.nix
index 4105ea90d3f1..07f01d25adf4 100644
--- a/pkgs/development/python-modules/crewai-cli/default.nix
+++ b/pkgs/development/python-modules/crewai-cli/default.nix
@@ -41,7 +41,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "crewai-cli";
-  version = "1.15.45";
+  version = "1.15.52";
   pyproject = true;
 
   inherit (crewai-core) src;
diff --git a/pkgs/development/python-modules/crewai-core/default.nix b/pkgs/development/python-modules/crewai-core/default.nix
index 714b7579bd1e..a720ea79d41e 100644
--- a/pkgs/development/python-modules/crewai-core/default.nix
+++ b/pkgs/development/python-modules/crewai-core/default.nix
@@ -27,14 +27,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "crewai-core";
-  version = "1.15.45";
+  version = "1.15.52";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "crewAIInc";
     repo = "crewAI";
     tag = finalAttrs.version;
-    hash = "sha256-zrZLtQr/qV79tdx0evGUxmSaGa983xc+62zCk4XjmyI=";
+    hash = "sha256-lyG3w2nvFkMFccnKIC+hprQ3gcxDcNxhE3nbd3HFgDk=";
   };
 
   sourceRoot = "${finalAttrs.src.name}/lib/crewai-core";
diff --git a/pkgs/development/python-modules/crewai/default.nix b/pkgs/development/python-modules/crewai/default.nix
index 8d1f9a7a2b7e..0499f602c594 100644
--- a/pkgs/development/python-modules/crewai/default.nix
+++ b/pkgs/development/python-modules/crewai/default.nix
@@ -59,7 +59,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "crewai";
-  version = "1.15.45";
+  version = "1.15.52";
   pyproject = true;
 
   inherit (crewai-core) src;
