From: "Nikita Denissov" <n.denissov@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312: fix doc build with docutils >= 0.22 and Sphinx 9.1
Date: Wed, 30 Dec 2026 13:57:48 +0000
Message-ID: <609443.patch.2d26ae8e6d07@nixpkgs.nixlore.dev>
In-Reply-To: <609443@nixpkgs.nixlore.dev>
References: <609443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609443/commits/2d26ae8e6d071fe3c69a7a5d8009c498e47f7808
X-GitHub-Login: ndenissov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Removes the legacy docutils enum converter monkey-patch in Doc/tools/extensions/pyspecific.py (see python/cpython#139257 and python/cpython#142056) and falls back to rendered['fragment'] in Doc/tools/extensions/glossary_search.py since Sphinx 9.1 removed html_body from render_partial().
---
 .../cpython/3.12/fix-doc-docutils-0.22.patch  | 44 +++++++++++++++++++
 .../interpreters/python/cpython/default.nix   |  5 +++
 2 files changed, 49 insertions(+)
 create mode 100644 pkgs/development/interpreters/python/cpython/3.12/fix-doc-docutils-0.22.patch

diff --git a/pkgs/development/interpreters/python/cpython/3.12/fix-doc-docutils-0.22.patch b/pkgs/development/interpreters/python/cpython/3.12/fix-doc-docutils-0.22.patch
new file mode 100644
index 000000000000..6140b0586996
--- /dev/null
+++ b/pkgs/development/interpreters/python/cpython/3.12/fix-doc-docutils-0.22.patch
@@ -0,0 +1,44 @@
+From 0000000000000000000000000000000000000000 Mon Sep 17 00:00:00 2001
+From: nixpkgs contributor <nixpkgs@nixos.org>
+Date: Wed, 30 Dec 2026 12:30:00 +0100
+Subject: [PATCH] doc: remove docutils enum converter monkey-patch
+
+Docutils >= 0.22 wraps enum converters with int(), causing
+TypeError when the monkey-patch returns None.
+
+See https://github.com/python/cpython/issues/139257
+and https://github.com/python/cpython/pull/142056.
+---
+ Doc/tools/extensions/pyspecific.py | 7 -------
+ Doc/tools/extensions/glossary_search.py | 2 +-
+ 2 files changed, 1 insertion(+), 8 deletions(-)
+
+diff --git a/Doc/tools/extensions/pyspecific.py b/Doc/tools/extensions/pyspecific.py
+--- a/Doc/tools/extensions/pyspecific.py
++++ b/Doc/tools/extensions/pyspecific.py
+@@ -24,13 +24,6 @@
+ # Used in conf.py and updated here by python/release-tools/run_release.py
+ SOURCE_URI = 'https://github.com/python/cpython/tree/3.12/%s'
+ 
+-# monkey-patch reST parser to disable alphabetic and roman enumerated lists
+-from docutils.parsers.rst.states import Body
+-Body.enum.converters['loweralpha'] = \
+-    Body.enum.converters['upperalpha'] = \
+-    Body.enum.converters['lowerroman'] = \
+-    Body.enum.converters['upperroman'] = lambda x: None
+-
+ 
+ class PyAwaitableMixin(object):
+     def handle_signature(self, sig, signode):
+diff --git a/Doc/tools/extensions/glossary_search.py b/Doc/tools/extensions/glossary_search.py
+--- a/Doc/tools/extensions/glossary_search.py
++++ b/Doc/tools/extensions/glossary_search.py
+@@ -38,7 +38,7 @@
+             rendered = app.builder.render_partial(definition)
+             terms[term.lower()] = {
+                 'title': term,
+-                'body': rendered['html_body'],
++                'body': rendered.get('html_body', rendered['fragment']),
+             }
+ 
+ 
diff --git a/pkgs/development/interpreters/python/cpython/default.nix b/pkgs/development/interpreters/python/cpython/default.nix
index 35a356e30a30..ba5dbbac73bc 100644
--- a/pkgs/development/interpreters/python/cpython/default.nix
+++ b/pkgs/development/interpreters/python/cpython/default.nix
@@ -821,6 +821,11 @@ stdenv.mkDerivation (finalAttrs: {
       inherit src;
       name = "python${pythonVersion}-${version}-doc";
 
+      # Remove docutils enum converter monkey-patch that breaks with docutils >= 0.22.
+      # See https://github.com/python/cpython/issues/139257
+      # and https://github.com/python/cpython/pull/142056.
+      patches = lib.optional (pythonVersion == "3.12") ./3.12/fix-doc-docutils-0.22.patch;
+
       dontConfigure = true;
 
       dontBuild = true;
