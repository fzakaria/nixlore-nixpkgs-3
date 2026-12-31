From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pylibmc: 1.6.3 -> 1.8.0
Date: Thu, 31 Dec 2026 03:41:54 +0000
Message-ID: <609700.patch.1f0070b07fc3@nixpkgs.nixlore.dev>
In-Reply-To: <609700@nixpkgs.nixlore.dev>
References: <609700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609700/commits/1f0070b07fc38d30c1fcaa3bad5a3e24a546f84c
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/lericson/pylibmc/compare/1.6.3...1.8.0

Changelog: https://github.com/lericson/pylibmc/releases/tag/1.8.0
---
 .../python-modules/pylibmc/default.nix        | 20 ++++++++++++-------
 1 file changed, 13 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/pylibmc/default.nix b/pkgs/development/python-modules/pylibmc/default.nix
index 1ee9addbe40f..5e159bce6d1b 100644
--- a/pkgs/development/python-modules/pylibmc/default.nix
+++ b/pkgs/development/python-modules/pylibmc/default.nix
@@ -2,28 +2,33 @@
   lib,
   buildPythonPackage,
   cyrus_sasl,
-  fetchPypi,
+  fetchFromGitHub,
   libmemcached,
+  setuptools,
   zlib,
 }:
 
 buildPythonPackage rec {
   pname = "pylibmc";
-  version = "1.6.3";
-  format = "setuptools";
+  version = "1.8.0";
+  pyproject = true;
 
-  src = fetchPypi {
-    inherit pname version;
-    hash = "sha256-7vpGEVU3q61l++LgMqzRs0Y9m/njNa9LCRbfTk0yBuA=";
+  src = fetchFromGitHub {
+    owner = "lericson";
+    repo = "pylibmc";
+    tag = version;
+    hash = "sha256-tBg8PVACkdn7GI0Pw9qbcIJ9oUisjRhM7hxrn3t+fwg=";
   };
 
+  build-system = [ setuptools ];
+
   buildInputs = [
     cyrus_sasl
     libmemcached
     zlib
   ];
 
-  setupPyBuildFlags = [ "--with-sasl2" ];
+  pypaBuildFlags = [ "--config-setting=--build-option=--with-sasl2" ];
 
   # Requires an external memcached server running
   doCheck = false;
@@ -31,6 +36,7 @@ buildPythonPackage rec {
   pythonImportsCheck = [ "pylibmc" ];
 
   meta = {
+    changelog = "https://github.com/lericson/pylibmc/releases/tag/${src.tag}";
     description = "Quick and small memcached client for Python";
     homepage = "http://sendapatch.se/projects/pylibmc/";
     license = lib.licenses.bsd3;
