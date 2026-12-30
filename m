From: "Henrique Oliveira" <github@m0streng0.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rcu: 5.1.1 -> 5.1.3
Date: Wed, 30 Dec 2026 15:03:56 +0000
Message-ID: <609466.patch.29f7d971e6c1@nixpkgs.nixlore.dev>
In-Reply-To: <609466@nixpkgs.nixlore.dev>
References: <609466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609466/commits/29f7d971e6c1ae4b5660c013760a8846413cc604
X-GitHub-Login: M0streng0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Version update; rebased the SyntaxWarnings patch for 5.1.3
and fixed a couple of factual errors in the patch comment.
---
 .../rc/rcu/Fix-Python-SyntaxWarnings.patch    | 20 +++++++++----------
 pkgs/by-name/rc/rcu/package.nix               | 15 ++++++++------
 2 files changed, 19 insertions(+), 16 deletions(-)

diff --git a/pkgs/by-name/rc/rcu/Fix-Python-SyntaxWarnings.patch b/pkgs/by-name/rc/rcu/Fix-Python-SyntaxWarnings.patch
index 820b094b913e..6326dcc494ca 100644
--- a/pkgs/by-name/rc/rcu/Fix-Python-SyntaxWarnings.patch
+++ b/pkgs/by-name/rc/rcu/Fix-Python-SyntaxWarnings.patch
@@ -38,7 +38,7 @@ index 0c78adf..f4d9d2e 100644
                             name)
          return sanitized
 diff --git a/src/model/rcu.py b/src/model/rcu.py
-index aa3034f..fc5d479 100644
+index a5f9c63..4f29435 100644
 --- a/src/model/rcu.py
 +++ b/src/model/rcu.py
 @@ -309,7 +309,7 @@ class RCU:
@@ -118,7 +118,7 @@ index 75833a8..a6b5b51 100644
          # no empty ones
          for ri in ret:
 diff --git a/src/panes/notebooks/pane.py b/src/panes/notebooks/pane.py
-index 50d8eaa..6fb137f 100644
+index 91e95ab..1bf30c0 100644
 --- a/src/panes/notebooks/pane.py
 +++ b/src/panes/notebooks/pane.py
 @@ -82,11 +82,11 @@ class NotebooksPane(UIController):
@@ -129,17 +129,17 @@ index 50d8eaa..6fb137f 100644
 -        '^3\.[0-4]\.[0-9]+\.[0-9]+$',
 -        '^3\.[0-9]\.[0-9]\.[0-9]+$',
 -        '^3\.1[0-9]\.[0-9]\.[0-9]+$',
--        '^3\.2[0-7]\.[0-9]\.[0-9]+$'
+-        '^3\.2[0-9]\.[0-9]\.[0-9]+$'
 +        r'^[1-2]\.[0-9]+\.[0-9]+\.[0-9]+$',
 +        r'^3\.[0-4]\.[0-9]+\.[0-9]+$',
 +        r'^3\.[0-9]\.[0-9]\.[0-9]+$',
 +        r'^3\.1[0-9]\.[0-9]\.[0-9]+$',
-+        r'^3\.2[0-7]\.[0-9]\.[0-9]+$'
++        r'^3\.2[0-9]\.[0-9]\.[0-9]+$'
      ]
  
      cli_args = [('--list-documents', True, None, 'list documents by ID, Name, and Timestamp'),
 diff --git a/src/panes/splash/pane.py b/src/panes/splash/pane.py
-index b0fcc7f..f9e36f5 100644
+index 8f63af8..f413b20 100644
 --- a/src/panes/splash/pane.py
 +++ b/src/panes/splash/pane.py
 @@ -82,11 +82,11 @@ class SplashPane(UIController):
@@ -150,12 +150,12 @@ index b0fcc7f..f9e36f5 100644
 -        '^3\.[0-4]\.[0-9]+\.[0-9]+$',
 -        '^3\.[0-9]\.[0-9]\.[0-9]+$',
 -        '^3\.1[0-9]\.[0-9]\.[0-9]+$',
--        '^3\.2[0-7]\.[0-9]\.[0-9]+$'
+-        '^3\.2[0-9]\.[0-9]\.[0-9]+$'
 +        r'^[1-2]\.[0-9]+\.[0-9]+\.[0-9]+$',
 +        r'^3\.[0-4]\.[0-9]+\.[0-9]+$',
 +        r'^3\.[0-9]\.[0-9]\.[0-9]+$',
 +        r'^3\.1[0-9]\.[0-9]\.[0-9]+$',
-+        r'^3\.2[0-7]\.[0-9]\.[0-9]+$'
++        r'^3\.2[0-9]\.[0-9]\.[0-9]+$'
      ]
  
      @classmethod
@@ -182,7 +182,7 @@ index b0fcc7f..f9e36f5 100644
          out = out.strip().splitlines()
          if len(err):
 diff --git a/src/panes/templates/pane.py b/src/panes/templates/pane.py
-index 352595a..b0ccc9d 100644
+index 68f8391..2a01a31 100644
 --- a/src/panes/templates/pane.py
 +++ b/src/panes/templates/pane.py
 @@ -47,11 +47,11 @@ class TemplatesPane(UIController):
@@ -193,12 +193,12 @@ index 352595a..b0ccc9d 100644
 -        '^3\.[0-4]\.[0-9]+\.[0-9]+$',
 -        '^3\.[0-9]\.[0-9]\.[0-9]+$',
 -        '^3\.1[0-9]\.[0-9]\.[0-9]+$',
--        '^3\.2[0-7]\.[0-9]\.[0-9]+$'
+-        '^3\.2[0-9]\.[0-9]\.[0-9]+$'
 +        r'^[1-2]\.[0-9]+\.[0-9]+\.[0-9]+$',
 +        r'^3\.[0-4]\.[0-9]+\.[0-9]+$',
 +        r'^3\.[0-9]\.[0-9]\.[0-9]+$',
 +        r'^3\.1[0-9]\.[0-9]\.[0-9]+$',
-+        r'^3\.2[0-7]\.[0-9]\.[0-9]+$'
++        r'^3\.2[0-9]\.[0-9]\.[0-9]+$'
      ]
  
      @classmethod
diff --git a/pkgs/by-name/rc/rcu/package.nix b/pkgs/by-name/rc/rcu/package.nix
index 2d807edb31b4..a42d3d220bd6 100644
--- a/pkgs/by-name/rc/rcu/package.nix
+++ b/pkgs/by-name/rc/rcu/package.nix
@@ -19,7 +19,7 @@
 }:
 python3Packages.buildPythonApplication rec {
   pname = "rcu";
-  version = "5.1.1";
+  version = "5.1.3";
 
   pyproject = false;
 
@@ -27,7 +27,7 @@ python3Packages.buildPythonApplication rec {
     let
       src-tarball = requireFile {
         name = "rcu-${version}-source.tar.gz";
-        hash = "sha256-6O2WULD4QAq20ax67gcr8DoNWehoIoFc1LGXFxROTLA=";
+        hash = "sha256-ew3Y3s9u6fyjp/2OmYjc6o3dQcbzRk1LE8qtjQCxWTo=";
         url = "https://www.davisr.me/projects/rcu/";
         meta = {
           # `requireFile` sets `lib.licenses.unfree` by default
@@ -46,10 +46,13 @@ python3Packages.buildPythonApplication rec {
   # These compatibility patches have been submitted upstream to the RCU developer via email.
   #
   # - Port-to-paramiko-5.x.patch: RCU vendors an old `transport.py` from paramiko.
-  #   This patch removes references to GSSAPI and SHA-1 Key Exchanges that were dropped in paramiko 5.0.0.
-  # - Fix-urllib-cafile.patch: Replaces the `cafile` kwarg in urllib (removed in Python 3.10) with an ssl context to fix the updater.
-  # - Fix-Python-SyntaxWarnings.patch: Converts regex strings with invalid escapes to raw strings to fix Python 3.12+ warnings.
-  #   Without this patch, these invalid escape sequences will become hard SyntaxErrors in Python 3.16.
+  #   This patch removes references to DSA keys (dropped in paramiko 4.0) and GSSAPI
+  #   / SHA-1 key exchanges (dropped in paramiko 5.0).
+  # - Fix-urllib-cafile.patch: Replaces the `cafile` kwarg in urllib (deprecated in
+  #   Python 3.6, removed in 3.13) with an ssl context to fix the updater.
+  # - Fix-Python-SyntaxWarnings.patch: Converts regex strings with invalid escapes to
+  #   raw strings to fix Python 3.12+ warnings. Without this patch, these invalid
+  #   escape sequences will eventually become hard SyntaxErrors.
   patches = [
     ./Port-to-paramiko-5.x.patch
     ./Fix-urllib-cafile.patch
