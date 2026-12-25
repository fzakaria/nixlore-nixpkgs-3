From: "beviu" <contact@beviu.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.sphinx: add patch for relative html_search_scorer
Date: Fri, 25 Dec 2026 15:45:52 +0000
Message-ID: <607264.patch.c0a422865e6b@nixpkgs.nixlore.dev>
In-Reply-To: <607264@nixpkgs.nixlore.dev>
References: <607264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607264/commits/c0a422865e6bf211e1704b28582ea76e462e1d97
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
 .../python-modules/sphinx/default.nix         |  2 ++
 .../sphinx/relative-html_search_scorer.patch  | 33 +++++++++++++++++++
 2 files changed, 35 insertions(+)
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
index 000000000000..ac64d88daad4
--- /dev/null
+++ b/pkgs/development/python-modules/sphinx/relative-html_search_scorer.patch
@@ -0,0 +1,33 @@
+From e6e37c9952b4185193a48c51927c35189ac4b6a1 Mon Sep 17 00:00:00 2001
+From: beviu <contact@beviu.com>
+Date: Fri, 25 Dec 2026 16:23:02 +0100
+Subject: [PATCH] Resolve html_search_score relative to confdir
+
+This matches the documentation of html_search_score.
+---
+ sphinx/builders/html/__init__.py | 5 ++++-
+ 1 file changed, 4 insertions(+), 1 deletion(-)
+
+diff --git a/sphinx/builders/html/__init__.py b/sphinx/builders/html/__init__.py
+index 953d8f04f..f8f2c85b0 100644
+--- a/sphinx/builders/html/__init__.py
++++ b/sphinx/builders/html/__init__.py
+@@ -431,11 +431,14 @@ def prepare_writing(self, docnames: Set[str]) -> None:
+             from sphinx.search import IndexBuilder
+ 
+             lang = self.config.html_search_language or self.config.language
++            scoring = self.config.html_search_scorer
++            if scoring:
++                scoring = str(self.confdir / scoring)
+             self.indexer = IndexBuilder(
+                 self.env,
+                 lang,
+                 self.config.html_search_options,
+-                self.config.html_search_scorer,
++                scoring,
+             )
+             self.load_indexer(docnames)
+ 
+-- 
+2.56.1
+
