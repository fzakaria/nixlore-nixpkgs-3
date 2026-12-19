From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/19] python3Packages.meteoalarmapi: 0.5.0 -> 0.12.0
Date: Sat, 19 Dec 2026 22:23:43 +0000
Message-ID: <604828.patch.faf43660cedd@nixpkgs.nixlore.dev>
In-Reply-To: <604828@nixpkgs.nixlore.dev>
References: <604828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604828/commits/faf43660cedd2940ce54c37e5b8c4492cc69886c
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261219222343.xY6Lk1Ly0LQci41KSZFPSYOooDSq7-XhlPslhuejdNg@z>

Diff: https://github.com/mastermc0/meteoalarmapi/compare/v0.5.0...v0.12.0

Changelog: https://github.com/mastermc0/meteoalarmapi/releases/tag/v0.12.0
---
 .../python-modules/meteoalarmapi/default.nix  | 25 ++++++++-----------
 1 file changed, 11 insertions(+), 14 deletions(-)

diff --git a/pkgs/development/python-modules/meteoalarmapi/default.nix b/pkgs/development/python-modules/meteoalarmapi/default.nix
index 6a4ac4fcff25..de2c0e33cc35 100644
--- a/pkgs/development/python-modules/meteoalarmapi/default.nix
+++ b/pkgs/development/python-modules/meteoalarmapi/default.nix
@@ -1,46 +1,43 @@
 {
   lib,
+  aiohttp,
+  aioresponses,
   buildPythonPackage,
   fetchFromGitHub,
   hatchling,
   pytestCheckHook,
   requests,
   requests-mock,
-  xmltodict,
 }:
 
 buildPythonPackage (finalAttrs: {
   pname = "meteoalarmapi";
-  version = "0.5.0";
+  version = "0.12.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "mastermc0";
     repo = "meteoalarmapi";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-5GZ5XHZmLcE7y6B2VCPeQDU8JbJl5O8DfYs92mtUtcU=";
+    hash = "sha256-xXZnovMDX4YJGfi6XM9CEX5q/wZ8WHmwDr9+084SSY0=";
   };
 
   build-system = [ hatchling ];
 
   dependencies = [
     requests
-    xmltodict
   ];
 
+  optional-dependencies = {
+    async = [ aiohttp ];
+  };
+
   nativeCheckInputs = [
+    aioresponses
     pytestCheckHook
     requests-mock
-  ];
-
-  disabledTests = [
-    # Attempts a real DNS lookup to simulate a connection failure.
-    "test_server_not_reachable"
-    # Expects a 404 response from the live MeteoAlarm feed.
-    "test_wrong_country_name"
-    # AssertionError: ServerError not raised by update_geocodes
-    "test_update_geocodes_without_listing"
-  ];
+  ]
+  ++ lib.concatAttrValues finalAttrs.passthru.optional-dependencies;
 
   pythonImportsCheck = [ "meteoalarmapi" ];
 
