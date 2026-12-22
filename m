From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pytube: 15.0.0 -> 16.2.1
Date: Tue, 22 Dec 2026 03:30:46 +0000
Message-ID: <605833.patch.9d11430d7948@nixpkgs.nixlore.dev>
In-Reply-To: <605833@nixpkgs.nixlore.dev>
References: <605833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605833/commits/9d11430d7948c443fc855c238cbea91423280906
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/pytube/pytube/compare/v15.0.0...v16.2.1

Changelog: https://github.com/pytube/pytube/releases/tag/v16.2.1
---
 .../python-modules/pytube/default.nix         | 20 ++++++++-----------
 1 file changed, 8 insertions(+), 12 deletions(-)

diff --git a/pkgs/development/python-modules/pytube/default.nix b/pkgs/development/python-modules/pytube/default.nix
index 1612ca3d2b42..4be2f2734a77 100644
--- a/pkgs/development/python-modules/pytube/default.nix
+++ b/pkgs/development/python-modules/pytube/default.nix
@@ -3,35 +3,31 @@
   buildPythonPackage,
   fetchFromGitHub,
   pytestCheckHook,
+  setuptools,
 }:
 
 buildPythonPackage rec {
   pname = "pytube";
-  version = "15.0.0";
-
-  format = "setuptools";
+  version = "16.2.1";
+  pyproject = true;
 
   src = fetchFromGitHub {
     owner = "pytube";
     repo = "pytube";
-    rev = "v${version}";
-    hash = "sha256-Nvs/YlOjk/P5nd1kpUnCM2n6yiEaqZP830UQI0Ug1rk=";
+    tag = "v${version}";
+    hash = "sha256-IwrPlOBKgiaRD4zG7Ib/Om/TfxjV8PFKX58epvprA/k=";
   };
 
+  build-system = [ setuptools ];
+
   nativeCheckInputs = [ pytestCheckHook ];
 
   disabledTests = [ "test_streaming" ];
 
-  disabledTestPaths = [
-    "tests/test_extract.py"
-    "tests/test_query.py"
-    "tests/test_streams.py"
-    "tests/test_main.py"
-  ];
-
   pythonImportsCheck = [ "pytube" ];
 
   meta = {
+    changelog = "https://github.com/pytube/pytube/releases/tag/${src.tag}";
     description = "Python 3 library for downloading YouTube Videos";
     mainProgram = "pytube";
     homepage = "https://github.com/nficano/pytube";
