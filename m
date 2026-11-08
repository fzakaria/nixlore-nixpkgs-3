From: =?utf-8?q?Attila_Ol=C3=A1h?= <attila@dorn.haus>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] python3Packages.opentelemetry-api: 1.43.0 -> 1.46.2
Date: Sun, 08 Nov 2026 22:59:52 +0000
Message-ID: <585167.patch.a22525c6a486@nixpkgs.nixlore.dev>
In-Reply-To: <585167@nixpkgs.nixlore.dev>
References: <585167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585167/commits/a22525c6a486ffe5c6b6aed7f8f37088705e2390
X-GitHub-Login: attilaolah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/open-telemetry/opentelemetry-python/compare/v1.43.0...v1.46.2

Changelog: https://github.com/open-telemetry/opentelemetry-python/releases/tag/v1.46.2
---
 .../python-modules/opentelemetry-api/default.nix            | 6 ++----
 .../python-modules/opentelemetry-sdk/default.nix            | 2 +-
 2 files changed, 3 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/opentelemetry-api/default.nix b/pkgs/development/python-modules/opentelemetry-api/default.nix
index c3af4ad016e0..2338b79cdfd4 100644
--- a/pkgs/development/python-modules/opentelemetry-api/default.nix
+++ b/pkgs/development/python-modules/opentelemetry-api/default.nix
@@ -14,7 +14,7 @@
 let
   self = buildPythonPackage rec {
     pname = "opentelemetry-api";
-    version = "1.43.0";
+    version = "1.46.2";
     pyproject = true;
 
     # to avoid breakage, every package in opentelemetry-python must inherit this version, src, and meta
@@ -22,7 +22,7 @@ let
       owner = "open-telemetry";
       repo = "opentelemetry-python";
       tag = "v${version}";
-      hash = "sha256-NnRx0sMVlht2CVXeKjP7mZlzhyOqU/YyveDMWRbmAD8=";
+      hash = "sha256-YrzKKmbhMvEG9Axp9jcXq5PUAL+bBhVhYqG/hNZQi0c=";
     };
 
     sourceRoot = "${src.name}/opentelemetry-api";
@@ -30,8 +30,6 @@ let
     build-system = [ hatchling ];
 
     dependencies = [
-      deprecated
-      importlib-metadata
       typing-extensions
     ];
 
diff --git a/pkgs/development/python-modules/opentelemetry-sdk/default.nix b/pkgs/development/python-modules/opentelemetry-sdk/default.nix
index e6999a8f1e54..fd9df76c67e7 100644
--- a/pkgs/development/python-modules/opentelemetry-sdk/default.nix
+++ b/pkgs/development/python-modules/opentelemetry-sdk/default.nix
@@ -31,7 +31,7 @@ let
       pytestCheckHook
     ];
 
-    disabledTestPaths = [ "tests/performance/benchmarks/" ];
+    disabledTestPaths = [ "benchmarks/" ];
 
     pythonImportsCheck = [ "opentelemetry.sdk" ];
 
