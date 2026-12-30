From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.prometheus-client: 0.25.0 -> 0.27.0
Date: Wed, 30 Dec 2026 06:25:35 +0000
Message-ID: <609309.patch.c1f16861b7a2@nixpkgs.nixlore.dev>
In-Reply-To: <609309@nixpkgs.nixlore.dev>
References: <609309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609309/commits/c1f16861b7a2d40e76aa1c29826a44ba28cd4097
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261230062535.BxcML6NKUsh2XrGPf0N6c7X6OeZAwOK4KXGcdzhQse4@z>

Diff: https://github.com/prometheus/client_python/compare/v0.25.0...v0.27.0

Changelog: https://github.com/prometheus/client_python/releases/tag/v0.27.0
---
 .../prometheus-client/default.nix             | 22 ++++++++-----------
 1 file changed, 9 insertions(+), 13 deletions(-)

diff --git a/pkgs/development/python-modules/prometheus-client/default.nix b/pkgs/development/python-modules/prometheus-client/default.nix
index 94ff16c15f47..2db430ff0f63 100644
--- a/pkgs/development/python-modules/prometheus-client/default.nix
+++ b/pkgs/development/python-modules/prometheus-client/default.nix
@@ -4,41 +4,39 @@
   buildPythonPackage,
   fetchFromGitHub,
   setuptools,
-  asgiref,
+  aiohttp,
+  django,
   twisted,
-  pytest-benchmark,
   pytestCheckHook,
-  nix-update-script,
 }:
 
 buildPythonPackage (finalAttrs: {
   pname = "prometheus-client";
-  version = "0.25.0";
+  version = "0.27.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "prometheus";
     repo = "client_python";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-vue/5ulOnKkYjiHYWgT6HZ5mhV2vqAstm44+zwm+po0=";
+    hash = "sha256-7DL2SPDEqISIrlxgzycxqoYzjOK2DNL1lecGJiQvOww=";
   };
 
   build-system = [ setuptools ];
 
-  dependencies = [ asgiref ];
-
-  optional-dependencies.twisted = [ twisted ];
+  optional-dependencies = {
+    aiohttp = [ aiohttp ];
+    django = [ django ];
+    twisted = [ twisted ];
+  };
 
   __darwinAllowLocalNetworking = true;
 
   nativeCheckInputs = [
-    pytest-benchmark
     pytestCheckHook
   ]
   ++ lib.concatAttrValues finalAttrs.passthru.optional-dependencies;
 
-  pytestFlags = [ "--benchmark-disable" ];
-
   pythonImportsCheck = [ "prometheus_client" ];
 
   disabledTests = lib.optionals stdenv.hostPlatform.isDarwin [
@@ -46,8 +44,6 @@ buildPythonPackage (finalAttrs: {
     "test_instance_ip_grouping_key"
   ];
 
-  passthru.updateScript = nix-update-script { };
-
   meta = {
     description = "Prometheus instrumentation library for Python applications";
     homepage = "https://github.com/prometheus/client_python";
