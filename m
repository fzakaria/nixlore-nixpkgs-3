From: =?utf-8?q?Gr=C3=A9gor_QU=C3=89TEL?= <48437427+gquetel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.{mlflow,mlflow-skinny,mlflow-tracing}: 3.18.1 -> 3.19.0
Date: Tue, 22 Dec 2026 10:57:30 +0000
Message-ID: <605947.patch.06114ba1cfcc@nixpkgs.nixlore.dev>
In-Reply-To: <605947@nixpkgs.nixlore.dev>
References: <605947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605947/commits/06114ba1cfccb3c268fd5f51f80be8481f4d3f7c
X-GitHub-Login: gquetel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/mlflow/mlflow/releases/tag/v3.19.0
---
 pkgs/development/python-modules/mlflow-skinny/default.nix  | 4 +---
 pkgs/development/python-modules/mlflow-tracing/default.nix | 2 +-
 pkgs/development/python-modules/mlflow/default.nix         | 4 ++--
 3 files changed, 4 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/mlflow-skinny/default.nix b/pkgs/development/python-modules/mlflow-skinny/default.nix
index a2682ac04de3..1bbc5c31ef7e 100644
--- a/pkgs/development/python-modules/mlflow-skinny/default.nix
+++ b/pkgs/development/python-modules/mlflow-skinny/default.nix
@@ -15,7 +15,6 @@
   databricks-sdk,
   fastapi,
   gitpython,
-  importlib-metadata,
   opentelemetry-api,
   opentelemetry-proto,
   opentelemetry-sdk,
@@ -41,7 +40,7 @@ buildPythonPackage (finalAttrs: {
     owner = "mlflow";
     repo = "mlflow";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Y2kMGtNwG3u1OxQ9JEPh46znq3hZ6kdpQwqzxVr8QbM=";
+    hash = "sha256-3umCoBm5fkcC//YfmqlFNdrNWlBqbEMEQ504r7KY3NY=";
   };
 
   postPatch = ''
@@ -63,7 +62,6 @@ buildPythonPackage (finalAttrs: {
     databricks-sdk
     fastapi
     gitpython
-    importlib-metadata
     opentelemetry-api
     opentelemetry-proto
     opentelemetry-sdk
diff --git a/pkgs/development/python-modules/mlflow-tracing/default.nix b/pkgs/development/python-modules/mlflow-tracing/default.nix
index b6540e20c3be..e1d6d53f68fb 100644
--- a/pkgs/development/python-modules/mlflow-tracing/default.nix
+++ b/pkgs/development/python-modules/mlflow-tracing/default.nix
@@ -26,7 +26,7 @@ buildPythonPackage (finalAttrs: {
     owner = "mlflow";
     repo = "mlflow";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Y2kMGtNwG3u1OxQ9JEPh46znq3hZ6kdpQwqzxVr8QbM=";
+    hash = "sha256-3umCoBm5fkcC//YfmqlFNdrNWlBqbEMEQ504r7KY3NY=";
   };
 
   postPatch = ''
diff --git a/pkgs/development/python-modules/mlflow/default.nix b/pkgs/development/python-modules/mlflow/default.nix
index e77064c59777..313cd2e62c4b 100644
--- a/pkgs/development/python-modules/mlflow/default.nix
+++ b/pkgs/development/python-modules/mlflow/default.nix
@@ -28,7 +28,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "mlflow";
-  version = "3.18.1";
+  version = "3.19.0";
   format = "wheel";
 
   # We build from the PyPI wheel rather than fetchFromGitHub, because the mlflow-server
@@ -39,7 +39,7 @@ buildPythonPackage (finalAttrs: {
     format = "wheel";
     dist = "py3";
     python = "py3";
-    hash = "sha256-CbbBX08O7k4pPUK/5KPP5+aqPqMu5HS2JaXXZT/lDts=";
+    hash = "sha256-0ohqMDups9bBcE++IMebePP8C/FlO02HzbAlD1oKL3E=";
   };
 
   # Nix-wrapped python populates sys.path via NIX_PYTHONPATH/site hooks,
