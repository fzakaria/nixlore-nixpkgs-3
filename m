From: "Ben Wolsieffer" <benwolsieffer@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python: pytest-mock: fix Python 3 compatibility
Date: Sun, 25 Feb 2018 02:08:30 +0000
Message-ID: <35517.patch.fa7c5c69a406@nixpkgs.nixlore.dev>
In-Reply-To: <35517@nixpkgs.nixlore.dev>
References: <35517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35517/commits/fa7c5c69a40665337ff3642ca3ec9afabb014be8
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds a patch that is already applied upstream
(https://github.com/pytest-dev/pytest-mock/pull/107), but has not been
released. This fixes the build with Python 3.
---
 .../python-modules/pytest-mock/default.nix    |  3 ++
 .../fix-python-3-compatibility.patch          | 29 +++++++++++++++++++
 2 files changed, 32 insertions(+)
 create mode 100644 pkgs/development/python-modules/pytest-mock/fix-python-3-compatibility.patch

diff --git a/pkgs/development/python-modules/pytest-mock/default.nix b/pkgs/development/python-modules/pytest-mock/default.nix
index 51ec2a1f4cbc..f182d7374c00 100644
--- a/pkgs/development/python-modules/pytest-mock/default.nix
+++ b/pkgs/development/python-modules/pytest-mock/default.nix
@@ -8,6 +8,9 @@ buildPythonPackage rec {
     inherit pname version;
     sha256 = "8ed6c9ac6b7565b226b4da2da48876c9198d76401ec8d9c5e4c69b45423e33f8";
   };
+  
+  # TODO: Remove when next version is released
+  patches = [ ./fix-python-3-compatibility.patch ];
 
   propagatedBuildInputs = [ pytest ] ++ lib.optional (!isPy3k) mock;
   nativeBuildInputs = [ setuptools_scm ];
diff --git a/pkgs/development/python-modules/pytest-mock/fix-python-3-compatibility.patch b/pkgs/development/python-modules/pytest-mock/fix-python-3-compatibility.patch
new file mode 100644
index 000000000000..14edbc8339e6
--- /dev/null
+++ b/pkgs/development/python-modules/pytest-mock/fix-python-3-compatibility.patch
@@ -0,0 +1,29 @@
+From 9214b5eaf45bbe99c86700dc998fd6ad97406cc5 Mon Sep 17 00:00:00 2001
+From: Ghislain Antony Vaillant <ghisvail@users.noreply.github.com>
+Date: Mon, 19 Feb 2018 08:51:25 +0000
+Subject: [PATCH] Fix Python 3 compatibility
+
+---
+ setup.py | 3 ++-
+ 1 file changed, 2 insertions(+), 1 deletion(-)
+
+diff --git a/setup.py b/setup.py
+index 095629c..cc3e87b 100644
+--- a/setup.py
++++ b/setup.py
+@@ -1,5 +1,6 @@
+ from setuptools import setup
+ 
++from io import open
+ 
+ setup(
+     name='pytest-mock',
+@@ -20,7 +21,7 @@
+     author='Bruno Oliveira',
+     author_email='nicoddemus@gmail.com',
+     description='Thin-wrapper around the mock package for easier use with py.test',
+-    long_description=open('README.rst').read(),
++    long_description=open('README.rst', encoding='utf-8').read(),
+     keywords="pytest mock",
+     classifiers=[
+         'Development Status :: 5 - Production/Stable',
