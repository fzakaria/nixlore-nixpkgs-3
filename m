From: "beviu" <contact@beviu.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.sphinx: add patch for relative html_search_scorer
Date: Fri, 25 Dec 2026 15:45:52 +0000
Message-ID: <607264.patch.59ac75224784@nixpkgs.nixlore.dev>
In-Reply-To: <607264@nixpkgs.nixlore.dev>
References: <607264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607264/commits/59ac752247842187e1785e0e6ff6a0b309788ec2
X-GitHub-Login: beviu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Python 3.14.11 started setting html_search_scorer in Doc/conf.py.

Sphinx's documentation says it's a path relative to the configuration
directory but the code doesn't actually do that.

Nixpkgs' sphinxHook executes sphinx-build in the current directory,
passing the sphinxRoot to it as an argument instead of cd-ing into the
sphinxRoot so Python's documentation was failing to build [1].

[1]: https://github.com/NixOS/nixpkgs/issues/607229
---
 .../python-modules/sphinx/default.nix         |  2 +
 .../sphinx/relative-html_search_scorer.patch  | 56 +++++++++++++++++++
 2 files changed, 58 insertions(+)
 create mode 100644 pkgs/development/python-modules/sphinx/relative-html_search_scorer.patch

diff --git a/pkgs/development/python-modules/sphinx/default.nix b/pkgs/development/python-modules/sphinx/default.nix
index aa484e77cdfb..8eaec7408cfb 100644
--- a/pkgs/development/python-modules/sphinx/default.nix
+++ b/pkgs/development/python-modules/sphinx/default.nix
@@ -60,6 +60,8 @@ buildPythonPackage rec {
     hash = "sha256-+rtGXOc8U2hd0Z1N8Y+ZucdgYFpppequSZ8ph6jB8dA=";
   };
 
+  patches = [ ./relative-html_search_scorer.patch ];
+
   build-system = [ flit-core ];
 
   dependencies = [
diff --git a/pkgs/development/python-modules/sphinx/relative-html_search_scorer.patch b/pkgs/development/python-modules/sphinx/relative-html_search_scorer.patch
new file mode 100644
index 000000000000..3acf88b7a07f
--- /dev/null
+++ b/pkgs/development/python-modules/sphinx/relative-html_search_scorer.patch
@@ -0,0 +1,56 @@
+From 0253cb5d9a3ad9c00a85d0fab9acae07cad0fb15 Mon Sep 17 00:00:00 2001
+From: beviu <contact@beviu.com>
+Date: Fri, 25 Dec 2026 16:23:02 +0100
+Subject: [PATCH] Make IndexBuilder take the scoring code directly
+
+Fix a bug where the html_search_scorer option is not read relative to
+confdir and move the reading to StandaloneHTMLBuilder.
+---
+ sphinx/builders/html/__init__.py | 9 ++++++++-
+ sphinx/search/__init__.py        | 6 +-----
+ 2 files changed, 9 insertions(+), 6 deletions(-)
+
+diff --git a/sphinx/builders/html/__init__.py b/sphinx/builders/html/__init__.py
+index 953d8f04f..1a1a8bc7d 100644
+--- a/sphinx/builders/html/__init__.py
++++ b/sphinx/builders/html/__init__.py
+@@ -431,11 +431,18 @@ def prepare_writing(self, docnames: Set[str]) -> None:
+             from sphinx.search import IndexBuilder
+ 
+             lang = self.config.html_search_language or self.config.language
++
++            if self.config.html_search_scorer:
++                with open(self.confdir / self.config.html_search_scorer, 'rb') as fp:
++                    scoring = fp.read().decode()
++            else:
++                scoring = None
++
+             self.indexer = IndexBuilder(
+                 self.env,
+                 lang,
+                 self.config.html_search_options,
+-                self.config.html_search_scorer,
++                scoring,
+             )
+             self.load_indexer(docnames)
+ 
+diff --git a/sphinx/search/__init__.py b/sphinx/search/__init__.py
+index 3d603c248..a12bc1383 100644
+--- a/sphinx/search/__init__.py
++++ b/sphinx/search/__init__.py
+@@ -311,11 +311,7 @@ def __init__(
+             # it's directly a class (e.g. added by app.add_search_language)
+             self.lang = lang_class(options)
+ 
+-        if scoring:
+-            with open(scoring, 'rb') as fp:
+-                self.js_scorer_code = fp.read().decode()
+-        else:
+-            self.js_scorer_code = ''
++        self.js_scorer_code = scoring
+         self.js_splitter_code = ''
+ 
+     def load(self, stream: _ReadableStream[str | bytes], format: Any) -> None:
+-- 
+2.56.1
+
