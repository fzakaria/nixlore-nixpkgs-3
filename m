From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.karton-dashboard: modernize
Date: Tue, 29 Dec 2026 21:41:49 +0000
Message-ID: <609138.patch.74fe2cad12af@nixpkgs.nixlore.dev>
In-Reply-To: <609138@nixpkgs.nixlore.dev>
References: <609138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609138/commits/74fe2cad12afc9635c8f85859fe22788f7a6bf6c
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../karton-dashboard/default.nix              | 22 ++++++++++++-------
 1 file changed, 14 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/python-modules/karton-dashboard/default.nix b/pkgs/development/python-modules/karton-dashboard/default.nix
index 5d46cea45d5a..610ad002afb1 100644
--- a/pkgs/development/python-modules/karton-dashboard/default.nix
+++ b/pkgs/development/python-modules/karton-dashboard/default.nix
@@ -6,33 +6,39 @@
   karton-core,
   mistune,
   networkx,
+  packaging,
   prometheus-client,
+  setuptools,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "karton-dashboard";
   version = "1.7.0";
-  format = "setuptools";
+  pyproject = true;
 
   src = fetchFromGitHub {
     owner = "CERT-Polska";
     repo = "karton-dashboard";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-DYfL//i1gJ0ci7jVPtrMKC8j+i5/L8rvmbs8zz6Eq2M=";
   };
 
   pythonRelaxDeps = [
     "Flask"
+    "karton-core"
     "mistune"
     "networkx"
-    "prometheus-client"
+    "prometheus_client"
   ];
 
-  propagatedBuildInputs = [
+  build-system = [ setuptools ];
+
+  dependencies = [
     flask
     karton-core
     mistune
     networkx
+    packaging
     prometheus-client
   ];
 
@@ -41,10 +47,10 @@ buildPythonPackage rec {
 
   meta = {
     description = "Web application that allows for Karton task and queue introspection";
-    mainProgram = "karton-dashboard";
     homepage = "https://github.com/CERT-Polska/karton-dashboard";
-    changelog = "https://github.com/CERT-Polska/karton-dashboard/releases/tag/v${version}";
+    changelog = "https://github.com/CERT-Polska/karton-dashboard/releases/tag/v${finalAttrs.src.tag}";
     license = lib.licenses.bsd3;
     maintainers = with lib.maintainers; [ fab ];
+    mainProgram = "karton-dashboard";
   };
-}
+})
