From: "Frederik Rietdijk" <fridh@fridh.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 81/85] python.pkgs.testtools: remove patch that is part of update to 1.8.1
Date: Mon, 01 Jan 2018 09:50:34 +0000
Message-ID: <33269.patch.5362b5386213@nixpkgs.nixlore.dev>
In-Reply-To: <33269@nixpkgs.nixlore.dev>
References: <33269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33269/commits/5362b5386213758524602c7e39fae2f344f81064
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/testtools/default.nix      |  1 -
 .../testtools_support_unittest2.patch         | 22 -------------------
 2 files changed, 23 deletions(-)
 delete mode 100644 pkgs/development/python-modules/testtools/testtools_support_unittest2.patch

diff --git a/pkgs/development/python-modules/testtools/default.nix b/pkgs/development/python-modules/testtools/default.nix
index 123d05e3a65c..2890dae0bb6e 100644
--- a/pkgs/development/python-modules/testtools/default.nix
+++ b/pkgs/development/python-modules/testtools/default.nix
@@ -25,7 +25,6 @@ buildPythonPackage rec {
 
   propagatedBuildInputs = [ pbr python_mimeparse extras lxml unittest2 ];
   buildInputs = [ traceback2 ];
-  patches = [ ./testtools_support_unittest2.patch ];
 
   # No tests in archive
   doCheck = false;
diff --git a/pkgs/development/python-modules/testtools/testtools_support_unittest2.patch b/pkgs/development/python-modules/testtools/testtools_support_unittest2.patch
deleted file mode 100644
index 545e5f01ec09..000000000000
--- a/pkgs/development/python-modules/testtools/testtools_support_unittest2.patch
+++ /dev/null
@@ -1,22 +0,0 @@
-From e600d12980ccb807ba1ca3fb6a4da1d0b89c02f6 Mon Sep 17 00:00:00 2001
-From: Robert Collins <robertc@robertcollins.net>
-Date: Wed, 1 Jul 2015 15:46:28 +1200
-Subject: [PATCH] Fix tests with unittest2 1.1.0 and higher.
-
-Change-Id: I4613d47852fbf901819f197f6e388ccaa717b53e
----
- testtools/tests/test_run.py | 1 +
- 1 file changed, 1 insertion(+)
-
-diff --git a/testtools/tests/test_run.py b/testtools/tests/test_run.py
-index ead716b..433b6f8 100644
---- a/testtools/tests/test_run.py
-+++ b/testtools/tests/test_run.py
-@@ -201,6 +201,7 @@ def test_run_list_failed_import(self):
-             run.main, ['prog', 'discover', '-l', broken.package.base, '*.py'], out)
-         self.assertEqual(2, exc.args[0])
-         self.assertThat(out.getvalue(), DocTestMatches("""\
-+unittest2.loader._FailedTest.runexample
- Failed to import test module: runexample
- Traceback (most recent call last):
-   File ".../loader.py", line ..., in _find_test_path
