From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 020/100] python3Packages.pytest-test-utils: fix build with pytest 9.2
Date: Fri, 01 Jan 2027 23:22:38 +0000
Message-ID: <610352.patch.f73f83256921@nixpkgs.nixlore.dev>
In-Reply-To: <610352@nixpkgs.nixlore.dev>
References: <610352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610352/commits/f73f83256921f04744c196c077c5dbe3a4d9f4db
X-GitHub-Login: init0-lux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Use pytest's public Approx class when available.

Assisted-by: Devin SWE2.1
---
 .../pytest-test-utils/default.nix             |  2 ++
 .../pytest-test-utils/pytest-9.2-compat.patch | 24 +++++++++++++++++++
 2 files changed, 26 insertions(+)
 create mode 100644 pkgs/development/python-modules/pytest-test-utils/pytest-9.2-compat.patch

diff --git a/pkgs/development/python-modules/pytest-test-utils/default.nix b/pkgs/development/python-modules/pytest-test-utils/default.nix
index 06e59b2b087c..288c19a49177 100644
--- a/pkgs/development/python-modules/pytest-test-utils/default.nix
+++ b/pkgs/development/python-modules/pytest-test-utils/default.nix
@@ -20,6 +20,8 @@ buildPythonPackage rec {
     hash = "sha256-19oNAFff++7ntMdlnMXYc2w5I+EzGwWJh+rB1IjNZGk=";
   };
 
+  patches = [ ./pytest-9.2-compat.patch ];
+
   build-system = [
     setuptools
     setuptools-scm
diff --git a/pkgs/development/python-modules/pytest-test-utils/pytest-9.2-compat.patch b/pkgs/development/python-modules/pytest-test-utils/pytest-9.2-compat.patch
new file mode 100644
index 000000000000..13148f42065a
--- /dev/null
+++ b/pkgs/development/python-modules/pytest-test-utils/pytest-9.2-compat.patch
@@ -0,0 +1,24 @@
+diff --git a/pytest_test_utils/_approx.py b/pytest_test_utils/_approx.py
+--- a/pytest_test_utils/_approx.py
++++ b/pytest_test_utils/_approx.py
+@@ -1,7 +1,10 @@
+ from datetime import datetime, timedelta
+ from typing import Optional
+ 
+-from _pytest.python_api import ApproxBase
++try:
++    from pytest import Approx as ApproxBase
++except ImportError:
++    from _pytest.python_api import ApproxBase
+ 
+ # pylint: disable=invalid-name
+ 
+@@ -22,7 +25,7 @@ class approx_datetime(ApproxBase):  # pylint: disable=abstract-method
+         assert isinstance(expected, datetime)
+         abs = abs or self.default_tolerance
+         assert abs >= timedelta(0), f"absolute tolerance can't be negative: {abs}"
+-        super().__init__(expected, abs=abs)
++        super().__init__(expected, rel=None, abs=abs, nan_ok=False)
+ 
+     def __repr__(self) -> str:  # pragma: no cover
+         """String repr for approx_datetime, shown during failure."""
