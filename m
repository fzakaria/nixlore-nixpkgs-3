From: =?utf-8?q?Attila_Ol=C3=A1h?= <attila@dorn.haus>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.gunicorn: 26.2.2 -> 27.0.1
Date: Fri, 23 Oct 2026 22:23:53 +0000
Message-ID: <578075.patch.ce91c32cacef@nixpkgs.nixlore.dev>
In-Reply-To: <578075@nixpkgs.nixlore.dev>
References: <578075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578075/commits/ce91c32cacef82a724638e339a5541dcccff901a
X-GitHub-Login: attilaolah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/benoitc/gunicorn/compare/26.2.2...27.0.1

Changelog: https://github.com/benoitc/gunicorn/releases/tag/27.0.1
---
 .../python-modules/gunicorn/default.nix       | 28 ++++++++++++-------
 1 file changed, 18 insertions(+), 10 deletions(-)

diff --git a/pkgs/development/python-modules/gunicorn/default.nix b/pkgs/development/python-modules/gunicorn/default.nix
index f580172a2648..bb9b0337d9c3 100644
--- a/pkgs/development/python-modules/gunicorn/default.nix
+++ b/pkgs/development/python-modules/gunicorn/default.nix
@@ -2,6 +2,7 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
+  stdenv,
 
   # build-system
   setuptools,
@@ -10,27 +11,29 @@
   packaging,
 
   # optional-dependencies
-  eventlet,
   gevent,
+  h2,
   tornado,
   setproctitle,
 
   # tests
+  inotify,
   pytest-asyncio,
   pytestCheckHook,
   pytest-cov-stub,
+  versionCheckHook,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "gunicorn";
-  version = "26.2.2";
+  version = "27.0.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "benoitc";
     repo = "gunicorn";
-    tag = version;
-    hash = "sha256-F1zjgh5iCmy3LExWhs0tWRjiqloHEUlD4IqVp7U+ht4=";
+    tag = finalAttrs.version;
+    hash = "sha256-ac51uUcXvh3Tur9k4HCwTcwfY+N5dMFVsVRR/V4kmes=";
   };
 
   build-system = [ setuptools ];
@@ -38,11 +41,14 @@ buildPythonPackage rec {
   dependencies = [ packaging ];
 
   optional-dependencies = {
-    gevent = [ gevent ];
-    eventlet = [ eventlet ];
+    gevent = [
+      gevent
+      packaging
+    ];
     tornado = [ tornado ];
     gthread = [ ];
     setproctitle = [ setproctitle ];
+    http2 = [ h2 ];
   };
 
   pythonImportsCheck = [ "gunicorn" ];
@@ -51,8 +57,10 @@ buildPythonPackage rec {
     pytest-asyncio
     pytestCheckHook
     pytest-cov-stub
+    versionCheckHook
   ]
-  ++ lib.concatAttrValues optional-dependencies;
+  ++ lib.concatAttrValues finalAttrs.passthru.optional-dependencies
+  ++ lib.optionals stdenv.hostPlatform.isLinux [ inotify ];
 
   disabledTests = [
     # failure while starting a gunicorn instance
@@ -67,9 +75,9 @@ buildPythonPackage rec {
   meta = {
     description = "WSGI HTTP Server for UNIX, fast clients and sleepy applications";
     homepage = "https://github.com/benoitc/gunicorn";
-    changelog = "https://github.com/benoitc/gunicorn/releases/tag/${version}";
+    changelog = "https://github.com/benoitc/gunicorn/releases/tag/${finalAttrs.version}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ getchoo ];
     mainProgram = "gunicorn";
   };
-}
+})
