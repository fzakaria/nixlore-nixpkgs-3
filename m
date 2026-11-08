From: =?utf-8?q?Attila_Ol=C3=A1h?= <attila@dorn.haus>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] python3Packages.opentelemetry-api: 1.43.0 -> 1.46.2
Date: Sun, 08 Nov 2026 22:59:52 +0000
Message-ID: <585167.patch.eff11f35b7fa@nixpkgs.nixlore.dev>
In-Reply-To: <585167@nixpkgs.nixlore.dev>
References: <585167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585167/commits/eff11f35b7fafaed529553f7216c1ba62a5893ff
X-GitHub-Login: attilaolah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/open-telemetry/opentelemetry-python/compare/v1.43.0...v1.46.2

Changelog: https://github.com/open-telemetry/opentelemetry-python/releases/tag/v1.46.2
---
 pkgs/development/python-modules/opentelemetry-api/default.nix | 4 ++--
 pkgs/development/python-modules/opentelemetry-sdk/default.nix | 2 +-
 2 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/opentelemetry-api/default.nix b/pkgs/development/python-modules/opentelemetry-api/default.nix
index ba3103a4ae53..2ca67eadc438 100644
--- a/pkgs/development/python-modules/opentelemetry-api/default.nix
+++ b/pkgs/development/python-modules/opentelemetry-api/default.nix
@@ -12,7 +12,7 @@
 let
   self = buildPythonPackage rec {
     pname = "opentelemetry-api";
-    version = "1.43.0";
+    version = "1.46.2";
     pyproject = true;
 
     # to avoid breakage, every package in opentelemetry-python must inherit this version, src, and meta
@@ -20,7 +20,7 @@ let
       owner = "open-telemetry";
       repo = "opentelemetry-python";
       tag = "v${version}";
-      hash = "sha256-NnRx0sMVlht2CVXeKjP7mZlzhyOqU/YyveDMWRbmAD8=";
+      hash = "sha256-YrzKKmbhMvEG9Axp9jcXq5PUAL+bBhVhYqG/hNZQi0c=";
     };
 
     sourceRoot = "${src.name}/opentelemetry-api";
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
 
