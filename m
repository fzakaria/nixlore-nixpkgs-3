From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 096/100] python3Packages.syrupy: drop superfluous patch
Date: Sat, 12 Dec 2026 15:20:48 +0000
Message-ID: <601400.patch.d7cba9bf74bf@nixpkgs.nixlore.dev>
In-Reply-To: <601400@nixpkgs.nixlore.dev>
References: <601400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601400/commits/d7cba9bf74bf43b008b7e8ddad5450714d81a2c9
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261212152048.10ia02c-8DOQm3b05OZAEJTFQH-MWfJqoxN5d8B4nFs@z>

---
 .../python-modules/syrupy/default.nix            |  4 ----
 .../syrupy/pytest-9.2-compat.patch               | 16 ----------------
 2 files changed, 20 deletions(-)
 delete mode 100644 pkgs/development/python-modules/syrupy/pytest-9.2-compat.patch

diff --git a/pkgs/development/python-modules/syrupy/default.nix b/pkgs/development/python-modules/syrupy/default.nix
index 4413dc04e961..5238973d9854 100644
--- a/pkgs/development/python-modules/syrupy/default.nix
+++ b/pkgs/development/python-modules/syrupy/default.nix
@@ -22,10 +22,6 @@ buildPythonPackage (finalAttrs: {
     hash = "sha256-JGMT3YZATFmO+QUg+ZHmRfYAPmTc00ptSLtIWGMA+xU=";
   };
 
-  patches = [
-    ./pytest-9.2-compat.patch
-  ];
-
   build-system = [ hatchling ];
 
   buildInputs = [ pytest ];
diff --git a/pkgs/development/python-modules/syrupy/pytest-9.2-compat.patch b/pkgs/development/python-modules/syrupy/pytest-9.2-compat.patch
deleted file mode 100644
index 01feac34846b..000000000000
--- a/pkgs/development/python-modules/syrupy/pytest-9.2-compat.patch
+++ /dev/null
@@ -1,16 +0,0 @@
-diff --git a/tests/integration/test_pytest_extension.py b/tests/integration/test_pytest_extension.py
-index e2469ac..d211169 100644
---- a/tests/integration/test_pytest_extension.py
-+++ b/tests/integration/test_pytest_extension.py
-@@ -5,7 +5,10 @@ def test_ignores_non_function_nodes(testdir, plugin_args):
-         class CustomItem(pytest.Item):
-             def __init__(self, name, **kwargs):
-                 super().__init__(name, **kwargs)
--                self._nodeid += "::CUSTOM"
-+
-+            @property
-+            def nodeid(self):
-+                return super().nodeid + "::CUSTOM"
- 
-             def runtest(self):
-                 pass
