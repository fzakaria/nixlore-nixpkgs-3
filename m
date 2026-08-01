From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.python-telegram: 0.19.0 -> 2.0.0
Date: Sat, 01 Aug 2026 10:03:09 +0000
Message-ID: <548030.patch.19ca53bc28eb@nixpkgs.nixlore.dev>
In-Reply-To: <548030@nixpkgs.nixlore.dev>
References: <548030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548030/commits/19ca53bc28ebaa39d9337c1bc3debec466f8fcbb
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260801100309.I-676B6rHXBSeMkJufxkhtRdQYyZ_Xstt6MtgNrlCY0@z>

---
 .../python-telegram/default.nix               | 25 +++++--------------
 1 file changed, 6 insertions(+), 19 deletions(-)

diff --git a/pkgs/development/python-modules/python-telegram/default.nix b/pkgs/development/python-modules/python-telegram/default.nix
index 68f9de681e7b..ca64dee82315 100644
--- a/pkgs/development/python-modules/python-telegram/default.nix
+++ b/pkgs/development/python-modules/python-telegram/default.nix
@@ -4,44 +4,31 @@
   buildPythonPackage,
   fetchFromGitHub,
   pytestCheckHook,
-  setuptools-scm,
-  setuptools,
+  hatchling,
   tdlib,
   telegram-text,
 }:
 
 buildPythonPackage rec {
   pname = "python-telegram";
-  version = "0.19.0";
+  version = "2.0.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "alexander-akhmetov";
     repo = "python-telegram";
     tag = version;
-    hash = "sha256-JnU59DZXpnaZXIY/apXQ2gBgiwT12rJIeVqzaP0l7Zk=";
+    hash = "sha256-bufPl4gf8AGkIrJV+AsHLX7wTbq4+1akFok+OVvvYA4=";
   };
 
-  postPatch = ''
-    # Remove bundled libtdjson
-    rm -fr telegram/lib
+  env.PYTHON_TELEGRAM_TDLIB_PATH = "${tdlib}/lib/libtdjson${stdenv.hostPlatform.extensions.sharedLibrary}";
 
-    substituteInPlace telegram/tdjson.py \
-      --replace-fail "ctypes.util.find_library(\"tdjson\")" \
-                "\"${tdlib}/lib/libtdjson${stdenv.hostPlatform.extensions.sharedLibrary}\""
-  '';
+  build-system = [ hatchling ];
 
-  build-inputs = [ setuptools ];
-
-  dependencies = [
-    setuptools-scm
-    telegram-text
-  ];
+  dependencies = [ telegram-text ];
 
   nativeCheckInputs = [ pytestCheckHook ];
 
-  disabledTests = [ "TestGetTdjsonTdlibPath" ];
-
   pythonImportsCheck = [ "telegram.client" ];
 
   meta = {
