From: "Frederik Rietdijk" <fridh@fridh.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/8] Python: use setuptools shim instead of our own
Date: Fri, 27 Jan 2017 17:58:51 +0000
Message-ID: <22210.patch.168d9ec6f22f@nixpkgs.nixlore.dev>
In-Reply-To: <22210@nixpkgs.nixlore.dev>
References: <22210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22210/commits/168d9ec6f22f36c7bd87b6352eb8c4f01151992c
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python/build-python-package-setuptools.nix     | 14 +++-----------
 pkgs/development/interpreters/python/run_setup.py  |  8 --------
 2 files changed, 3 insertions(+), 19 deletions(-)
 delete mode 100644 pkgs/development/interpreters/python/run_setup.py

diff --git a/pkgs/development/interpreters/python/build-python-package-setuptools.nix b/pkgs/development/interpreters/python/build-python-package-setuptools.nix
index da1311f9c61d..716c25041413 100644
--- a/pkgs/development/interpreters/python/build-python-package-setuptools.nix
+++ b/pkgs/development/interpreters/python/build-python-package-setuptools.nix
@@ -17,24 +17,16 @@
 , postShellHook ? ""
 , ... } @ attrs:
 
-let
-  # use setuptools shim (so that setuptools is imported before distutils)
-  # pip does the same thing: https://github.com/pypa/pip/pull/3265
-  setuppy = ./run_setup.py;
-
-in attrs // {
-  # we copy nix_run_setup.py over so it's executed relative to the root of the source
-  # many project make that assumption
+attrs // {
   buildPhase = attrs.buildPhase or ''
     runHook preBuild
-    cp ${setuppy} nix_run_setup.py
-    ${python.interpreter} nix_run_setup.py ${lib.optionalString (setupPyBuildFlags != []) ("build_ext " + (lib.concatStringsSep " " setupPyBuildFlags))} bdist_wheel
+    ${python.interpreter} -m setuptools.launch setup.py ${lib.optionalString (setupPyBuildFlags != []) ("build_ext " + (lib.concatStringsSep " " setupPyBuildFlags))} bdist_wheel
     runHook postBuild
   '';
 
   installCheckPhase = attrs.checkPhase or ''
     runHook preCheck
-    ${python.interpreter} nix_run_setup.py test
+    ${python.interpreter} -m setuptools.launch setup.py test
     runHook postCheck
   '';
 
diff --git a/pkgs/development/interpreters/python/run_setup.py b/pkgs/development/interpreters/python/run_setup.py
deleted file mode 100644
index e3a530eb0cb6..000000000000
--- a/pkgs/development/interpreters/python/run_setup.py
+++ /dev/null
@@ -1,8 +0,0 @@
-# -*- coding: utf-8 -*-
-
-import setuptools
-import tokenize
-
-__file__='setup.py';
-
-exec(compile(getattr(tokenize, 'open', open)(__file__).read().replace('\\r\\n', '\\n'), __file__, 'exec'))
