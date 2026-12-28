From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.jamo: cleanup, fix
Date: Mon, 28 Dec 2026 16:41:02 +0000
Message-ID: <608568.patch.a590523aeaa7@nixpkgs.nixlore.dev>
In-Reply-To: <608568@nixpkgs.nixlore.dev>
References: <608568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608568/commits/a590523aeaa7cc386c98a653d6701cc7b7ed8796
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261228164102.3Fvs1IQltO4M78_kOmMRyiH5kPUDVU5XBHndhbFixXc@z>

---
 .../python-modules/jamo/default.nix           | 28 +++++++++++++++----
 1 file changed, 22 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/jamo/default.nix b/pkgs/development/python-modules/jamo/default.nix
index 0786cb031561..15d8c94e40ee 100644
--- a/pkgs/development/python-modules/jamo/default.nix
+++ b/pkgs/development/python-modules/jamo/default.nix
@@ -2,30 +2,46 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
+
+  # build-system
+  setuptools,
+
+  # tests
   pytestCheckHook,
 }:
-
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "jamo";
   version = "0.4.1";
-  format = "setuptools";
+  pyproject = true;
 
   src = fetchFromGitHub {
     owner = "JDongian";
     repo = "python-jamo";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-QHI3Rqf1aQOsW49A/qnIwRnPuerbtyerf+eWIiEvyho=";
   };
 
+  postPatch = ''
+    cat jamo/__init__.py
+    substituteInPlace jamo/__init__.py \
+      --replace-fail \
+        "__version__ = '0.4.2'" \
+        "__version__ = '${finalAttrs.version}'"
+  '';
+
+  build-system = [
+    setuptools
+  ];
+
   pythonImportsCheck = [ "jamo" ];
 
   nativeCheckInputs = [ pytestCheckHook ];
 
   meta = {
-    changelog = "https://github.com/JDongian/python-jamo/releases/tag/v${version}";
     description = "Hangul syllable decomposition and synthesis using jamo";
     homepage = "https://github.com/JDongian/python-jamo";
+    changelog = "https://github.com/JDongian/python-jamo/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.asl20;
     teams = [ lib.teams.tts ];
   };
-}
+})
