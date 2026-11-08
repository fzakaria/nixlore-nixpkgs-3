From: =?utf-8?q?Attila_Ol=C3=A1h?= <attila@dorn.haus>
To: nixpkgs@nixlore.dev
Subject: [PATCH 9/9] python3Packages.opentelemetry-instrumentation: 0.66b2 -> 0.67b2
Date: Sun, 08 Nov 2026 23:00:00 +0000
Message-ID: <585167.patch.07bcc5fbb371@nixpkgs.nixlore.dev>
In-Reply-To: <585167@nixpkgs.nixlore.dev>
References: <585167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585167/commits/07bcc5fbb3712b4d25494cdc43849bcb1d6861ae
X-GitHub-Login: attilaolah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/open-telemetry/opentelemetry-python-contrib/compare/v0.66b2...v0.67b2

Changelog: https://github.com/open-telemetry/opentelemetry-python-contrib/releases/tag/vv0.67b2
---
 .../opentelemetry-instrumentation/default.nix             | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/opentelemetry-instrumentation/default.nix b/pkgs/development/python-modules/opentelemetry-instrumentation/default.nix
index 5f7bff7c4a63..ce179be85827 100644
--- a/pkgs/development/python-modules/opentelemetry-instrumentation/default.nix
+++ b/pkgs/development/python-modules/opentelemetry-instrumentation/default.nix
@@ -6,13 +6,13 @@
   opentelemetry-api,
   opentelemetry-test-utils,
   pytestCheckHook,
-  setuptools,
+  packaging,
   wrapt,
 }:
 
 buildPythonPackage (finalAttrs: {
   pname = "opentelemetry-instrumentation";
-  version = "0.66b2";
+  version = "0.67b2";
   pyproject = true;
 
   # To avoid breakage, every package in opentelemetry-python-contrib must inherit this version, src, and meta
@@ -20,7 +20,7 @@ buildPythonPackage (finalAttrs: {
     owner = "open-telemetry";
     repo = "opentelemetry-python-contrib";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-HGFhu+OcdFIYtrsv7ChGovLimaG+a1WM6rUtB+kxOUo=";
+    hash = "sha256-GlYP4gsO4snm7yXPbxY1567Qvh5QIMXsLKy4OQfd1eo=";
   };
 
   sourceRoot = "${finalAttrs.src.name}/opentelemetry-instrumentation";
@@ -29,7 +29,7 @@ buildPythonPackage (finalAttrs: {
 
   dependencies = [
     opentelemetry-api
-    setuptools
+    packaging
     wrapt
   ];
 
