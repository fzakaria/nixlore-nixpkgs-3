From: "sephi" <sephi@nibelheim.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.wagtail-modeladmin: fix build, clean up legacy patches
Date: Fri, 01 Jan 2027 20:34:42 +0000
Message-ID: <610273.patch.211d729c3f42@nixpkgs.nixlore.dev>
In-Reply-To: <610273@nixpkgs.nixlore.dev>
References: <610273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610273/commits/211d729c3f424574c7ac772e0442d77fcb3cfb2e
X-GitHub-Login: sephii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../wagtail-modeladmin/default.nix               | 16 ++++------------
 1 file changed, 4 insertions(+), 12 deletions(-)

diff --git a/pkgs/development/python-modules/wagtail-modeladmin/default.nix b/pkgs/development/python-modules/wagtail-modeladmin/default.nix
index 4f2109307a17..5d65c6dba248 100644
--- a/pkgs/development/python-modules/wagtail-modeladmin/default.nix
+++ b/pkgs/development/python-modules/wagtail-modeladmin/default.nix
@@ -20,16 +20,11 @@ buildPythonPackage rec {
     hash = "sha256-yrmG1Qyx2ULkKhKY/ltip3RE1TdzZqtC8nwdU+7wMxM=";
   };
 
-  # Fail with `AssertionError`
-  # AssertionError: <Warning: level=30,... > not found in [<Warning: ...>]
+  # TODO: remove once
+  # https://github.com/wagtail-nest/wagtail-modeladmin/pull/67 has been merged
   postPatch = ''
-    substituteInPlace wagtail_modeladmin/test/tests/test_simple_modeladmin.py \
-      --replace-fail \
-        "def test_model_with_single_tabbed_panel_only(" \
-        "def no_test_model_with_single_tabbed_panel_only(" \
-      --replace-fail \
-        "def test_model_with_two_tabbed_panels_only(" \
-        "def no_test_model_with_two_tabbed_panels_only("
+    substituteInPlace pyproject.toml \
+      --replace-fail 'flit_core >=3.2,<4' 'flit_core'
   '';
 
   build-system = [ flit-core ];
@@ -45,9 +40,6 @@ buildPythonPackage rec {
   checkPhase = ''
     runHook preCheck
 
-    # AssertionError: 3 != 1 : Found 3 instances of 'error-message' in response (expected 1)
-    rm wagtail_modeladmin/test/tests/test_simple_modeladmin.py
-
     ${python.interpreter} testmanage.py test
 
     runHook postCheck
