From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/19] gixy: 0.1.21 -> 0.13.0
Date: Tue, 16 Dec 2025 21:41:39 +0000
Message-ID: <471466.patch.dc84c8b70f43@nixpkgs.nixlore.dev>
In-Reply-To: <471466@nixpkgs.nixlore.dev>
References: <471466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471466/commits/dc84c8b70f4311441e588a0ac85cf310a4f9ace1
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Switch from yandex upstream to MegaManSec's gixy-ng fork.
---
 pkgs/by-name/gi/gixy/package.nix             | 76 ++++++++------------
 pkgs/by-name/gi/gixy/python3.13-compat.patch | 25 -------
 2 files changed, 28 insertions(+), 73 deletions(-)
 delete mode 100644 pkgs/by-name/gi/gixy/python3.13-compat.patch

diff --git a/pkgs/by-name/gi/gixy/package.nix b/pkgs/by-name/gi/gixy/package.nix
index 0eacc0d501d9..0a0f33bc7f18 100644
--- a/pkgs/by-name/gi/gixy/package.nix
+++ b/pkgs/by-name/gi/gixy/package.nix
@@ -1,81 +1,61 @@
 {
   lib,
   fetchFromGitHub,
-  fetchpatch2,
-  python3,
+  python3Packages,
   nginx,
 }:
 
-let
-  python = python3.override {
-    self = python;
-    packageOverrides = self: super: {
-      pyparsing = super.pyparsing.overridePythonAttrs rec {
-        version = "2.4.7";
-        src = fetchFromGitHub {
-          owner = "pyparsing";
-          repo = "pyparsing";
-          rev = "pyparsing_${version}";
-          sha256 = "14pfy80q2flgzjcx8jkracvnxxnr59kjzp3kdm5nh232gk1v6g6h";
-        };
-        nativeBuildInputs = [ super.setuptools ];
-      };
-    };
-  };
-in
-python.pkgs.buildPythonApplication rec {
+python3Packages.buildPythonApplication (finalAttrs: {
   pname = "gixy";
-  version = "0.1.21";
+  version = "0.13.0";
   pyproject = true;
 
-  # fetching from GitHub because the PyPi source is missing the tests
   src = fetchFromGitHub {
-    owner = "yandex";
-    repo = "gixy";
-    rev = "v${version}";
-    sha256 = "sha256-Ak2UTP0gDKoac/rR2h1XCUKld1b41O466ogZNQ1yQN0=";
+    owner = "MegaManSec";
+    repo = "Gixy-Next";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-/WbbZfEc27IWqTV/+w1LaLosfeYeYkHBLnSOnWn9mXo=";
   };
 
-  patches = [
-    # Migrate tests to pytest
-    # https://github.com/yandex/gixy/pull/146
-    (fetchpatch2 {
-      name = "migrate-tests-to-pytest.patch";
-      url = "https://github.com/yandex/gixy/compare/6f68624a7540ee51316651bda656894dc14c9a3e...b1c6899b3733b619c244368f0121a01be028e8c2.diff?full_index=1";
-      hash = "sha256-qIKKTC65ewZqiKiNLcaglKEdFh0SBZMJgIvY41/7WUc=";
-    })
-    ./python3.13-compat.patch
-  ];
+  postPatch = ''
+    substituteInPlace tests/cli/test_main.py tests/plugins/test_origins_determinism.py \
+      --replace-fail 'sys.executable, "-m", "gixy.cli.main"' '"gixy"'
+  '';
 
-  build-system = [ python.pkgs.setuptools ];
+  build-system = [ python3Packages.setuptools ];
 
-  dependencies = with python.pkgs; [
+  dependencies = with python3Packages; [
+    crossplane
     cached-property
     configargparse
-    pyparsing
     jinja2
-    six
+    tldextract
   ];
 
-  nativeCheckInputs = [ python.pkgs.pytestCheckHook ];
+  nativeCheckInputs = [ python3Packages.pytestCheckHook ];
 
-  pythonRemoveDeps = [ "argparse" ];
+  preCheck = ''
+    export PATH=$out/bin:$PATH
+  '';
 
   passthru = {
     inherit (nginx.passthru) tests;
   };
 
   meta = {
-    description = "Nginx configuration static analyzer";
-    mainProgram = "gixy";
+    changelog = "https://github.com/MegaManSec/Gixy-Next/releases/tag/${finalAttrs.src.tag}";
+    description = "NGINX Configuration Security Scanner & Performance Checker";
     longDescription = ''
-      Gixy is a tool to analyze Nginx configuration.
-      The main goal of Gixy is to prevent security misconfiguration and automate flaw detection.
+      Gixy-Next (Gixy) is an open-source NGINX configuration security scanner
+      and hardening tool that statically analyzes your nginx.conf to detect
+      security misconfigurations, hardening gaps, and common performance
+      pitfalls before they reach production.
     '';
-    homepage = "https://github.com/yandex/gixy";
+    homepage = "https://github.com/MegaManSec/Gixy-Next";
     sourceProvenance = [ lib.sourceTypes.fromSource ];
     license = lib.licenses.mpl20;
     maintainers = [ ];
+    mainProgram = "gixy";
     platforms = lib.platforms.unix;
   };
-}
+})
diff --git a/pkgs/by-name/gi/gixy/python3.13-compat.patch b/pkgs/by-name/gi/gixy/python3.13-compat.patch
deleted file mode 100644
index c7265461ffad..000000000000
--- a/pkgs/by-name/gi/gixy/python3.13-compat.patch
+++ /dev/null
@@ -1,25 +0,0 @@
-diff --git a/gixy/core/sre_parse/sre_parse.py b/gixy/core/sre_parse/sre_parse.py
-index df69044..f90c795 100644
---- a/gixy/core/sre_parse/sre_parse.py
-+++ b/gixy/core/sre_parse/sre_parse.py
-@@ -14,7 +14,7 @@ from __future__ import print_function
- 
- """Internal support module for sre"""
- 
--from sre_constants import *
-+from gixy.core.sre_parse.sre_constants import *
- 
- SPECIAL_CHARS = ".\\[{()*+?^$|"
- REPEAT_CHARS = "*+?{"
-diff --git a/tests/plugins/test_simply.py b/tests/plugins/test_simply.py
-index 1a33c63..7d5a32f 100644
---- a/tests/plugins/test_simply.py
-+++ b/tests/plugins/test_simply.py
-@@ -5,6 +5,7 @@ from os import path
- import json
- 
- from ..utils import *
-+from gixy.formatters.base import BaseFormatter
- from gixy.core.manager import Manager as Gixy
- from gixy.core.plugins_manager import PluginsManager
- from gixy.core.config import Config
