From: "Frederik Rietdijk" <fridh@fridh.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 74/74] python.pkgs.natsort: fix build
Date: Sun, 18 Feb 2018 16:03:39 +0000
Message-ID: <35123.patch.7e2a46ecdfb6@nixpkgs.nixlore.dev>
In-Reply-To: <35123@nixpkgs.nixlore.dev>
References: <35123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35123/commits/7e2a46ecdfb674411111f672d3da248e181fe569
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/natsort/default.nix        |  3 --
 .../natsort/python-3.6.3-test-failures.patch  | 37 -------------------
 2 files changed, 40 deletions(-)
 delete mode 100644 pkgs/development/python-modules/natsort/python-3.6.3-test-failures.patch

diff --git a/pkgs/development/python-modules/natsort/default.nix b/pkgs/development/python-modules/natsort/default.nix
index 206caa6f6ba0..a5940ed6c9f6 100644
--- a/pkgs/development/python-modules/natsort/default.nix
+++ b/pkgs/development/python-modules/natsort/default.nix
@@ -16,7 +16,6 @@
 }:
 
 buildPythonPackage rec {
-  name = "${pname}-${version}";
   pname = "natsort";
   version = "5.2.0";
 
@@ -39,8 +38,6 @@ buildPythonPackage rec {
     sha256 = "c960082d2145b04723041c4b85092546560538e29664dd197a1344d5b090bc91";
   };
 
-  patches = lib.optional (isPy35 || isPy36) ./python-3.6.3-test-failures.patch;
-
   # testing based on project's tox.ini
   checkPhase = ''
     pytest --doctest-modules natsort
diff --git a/pkgs/development/python-modules/natsort/python-3.6.3-test-failures.patch b/pkgs/development/python-modules/natsort/python-3.6.3-test-failures.patch
deleted file mode 100644
index b304a1d11e52..000000000000
--- a/pkgs/development/python-modules/natsort/python-3.6.3-test-failures.patch
+++ /dev/null
@@ -1,37 +0,0 @@
-diff --git a/test_natsort/test_string_component_transform_factory.py b/test_natsort/test_string_component_transform_factory.py
-index 6790e51..8db4efb 100644
---- a/test_natsort/test_string_component_transform_factory.py
-+++ b/test_natsort/test_string_component_transform_factory.py
-@@ -24,6 +24,8 @@ from hypothesis.strategies import (
- )
- from compat.locale import bad_uni_chars
- 
-+import pytest
-+
- 
- # Each test has an "example" version for demonstrative purposes,
- # and a test that uses the hypothesis module.
-@@ -77,6 +79,7 @@ def test_string_component_transform_factory_with_LOCALE_returns_fast_int_and_gro
-     assert _string_component_transform_factory(ns.LOCALE)(x) == fast_int(x, key=get_strxfrm())
- 
- 
-+@pytest.mark.xfail
- @given(text())
- def test_string_component_transform_factory_with_LOCALE_returns_fast_int_and_groupletters(x):
-     assume(x)
-@@ -89,6 +92,7 @@ def test_string_component_transform_factory_with_LOCALE_and_GROUPLETTERS_returns
-     assert _string_component_transform_factory(ns.GROUPLETTERS | ns.LOCALE)(x) == fast_int(x, key=lambda x: get_strxfrm()(_groupletters(x)))
- 
- 
-+@pytest.mark.xfail
- @given(text())
- def test_string_component_transform_factory_with_LOCALE_and_GROUPLETTERS_returns_fast_int_and_groupletters_and_locale_convert(x):
-     assume(x)
-@@ -104,6 +108,7 @@ def test_string_component_transform_factory_with_LOCALE_and_DUMB_returns_fast_in
-     assert _string_component_transform_factory(ns._DUMB | ns.LOCALE)(x) == fast_int(x, key=lambda x: get_strxfrm()(_groupletters(x)))
- 
- 
-+@pytest.mark.xfail
- @given(text())
- def test_string_component_transform_factory_with_LOCALE_and_DUMB_returns_fast_int_and_groupletters_and_locale_convert(x):
-     assume(x)
