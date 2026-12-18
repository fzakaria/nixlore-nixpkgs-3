From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.phart: modernzie
Date: Fri, 18 Dec 2026 13:12:56 +0000
Message-ID: <604210.patch.59b32b64341f@nixpkgs.nixlore.dev>
In-Reply-To: <604210@nixpkgs.nixlore.dev>
References: <604210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604210/commits/59b32b64341ff3c1ccdb6825c7db099bb2280ced
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/phart/default.nix          | 33 +++++++------------
 1 file changed, 12 insertions(+), 21 deletions(-)

diff --git a/pkgs/development/python-modules/phart/default.nix b/pkgs/development/python-modules/phart/default.nix
index cad05b66ffb1..17d8ddb04800 100644
--- a/pkgs/development/python-modules/phart/default.nix
+++ b/pkgs/development/python-modules/phart/default.nix
@@ -5,45 +5,37 @@
   hatchling,
   networkx,
   numpy,
-  pytestCheckHook,
-  pytest-cov-stub,
   pydot,
-  pythonAtLeast,
+  pytest-cov-stub,
+  pytestCheckHook,
 }:
 
 buildPythonPackage (finalAttrs: {
   pname = "phart";
   version = "2.3.2";
+  pyproject = true;
 
   src = fetchPypi {
     inherit (finalAttrs) pname version;
     hash = "sha256-iBl2Gdobo+Xz68b41XvQzfOD/1Js7WDODAxe5gQAd4Q=";
   };
 
-  pyproject = true;
-
-  build-system = [
-    hatchling
-  ];
-
-  preCheck = ''
-    export PATH=$out/bin:$PATH
-  '';
+  build-system = [ hatchling ];
 
-  dependencies = [
-    networkx
-  ];
+  dependencies = [ networkx ];
 
   nativeCheckInputs = [
     numpy
-    pytestCheckHook
-    pytest-cov-stub
     pydot
+    pytest-cov-stub
+    pytestCheckHook
   ];
 
-  pythonImportsCheck = [
-    "phart"
-  ];
+  pythonImportsCheck = [ "phart" ];
+
+  preCheck = ''
+    export PATH=$out/bin:$PATH
+  '';
 
   meta = {
     description = "Python Hierarchical ASCII Representation Tool";
@@ -51,6 +43,5 @@ buildPythonPackage (finalAttrs: {
     changelog = "https://github.com/scottvr/phart/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ b-rodrigues ];
-    broken = !pythonAtLeast "3.14";
   };
 })
