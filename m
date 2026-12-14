From: "Chuang Zhu" <git@chuang.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pyqtgraph: fix tests with Qt 6.12.1
Date: Mon, 14 Dec 2026 11:03:53 +0000
Message-ID: <602282.patch.2b874da61e7a@nixpkgs.nixlore.dev>
In-Reply-To: <602282@nixpkgs.nixlore.dev>
References: <602282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602282/commits/2b874da61e7adfdd7489a858a7a34959538bded8
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bumping qt 6.12.0 -> 6.12.1 broke test_arrayToQPath.
Fix the test, as upstream did in
https://github.com/pyqtgraph/pyqtgraph/pull/3642/changes#diff-f98909e4b12774660110f3dd91988cef3428192aae2b73ac556680370a64ba9bL413

Resolves #599862

Assisted-by: Claude Code (claude-opus-5-5)
(cherry picked from commit c3b166b8efd5d8b9ff7213de266a779d9278319d)
---
 .../development/python-modules/pyqtgraph/default.nix | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/pkgs/development/python-modules/pyqtgraph/default.nix b/pkgs/development/python-modules/pyqtgraph/default.nix
index 6ee92d850f6e..eef68e170fe3 100644
--- a/pkgs/development/python-modules/pyqtgraph/default.nix
+++ b/pkgs/development/python-modules/pyqtgraph/default.nix
@@ -3,6 +3,7 @@
   stdenv,
   buildPythonPackage,
   fetchFromGitHub,
+  fetchpatch,
 
   # build-system
   setuptools,
@@ -38,6 +39,17 @@ buildPythonPackage (finalAttrs: {
     hash = "sha256-T5rhaBtcKP/sYjCmYNMYR0BGttkiLhWTfEbZNeAdJJ0=";
   };
 
+  patches = [
+    # Qt 6.12.1 folds consecutive MoveTo elements when reading a QPainterPath
+    # from a QDataStream; adjust the test expectation accordingly.
+    # Remove once a release includes https://github.com/pyqtgraph/pyqtgraph/pull/3642
+    (fetchpatch {
+      url = "https://github.com/pyqtgraph/pyqtgraph/commit/36b2206ff426e4dbd915a8e8247c483165f2a253.patch";
+      includes = [ "tests/test_functions.py" ];
+      hash = "sha256-cziRJHNfy6tUbzL+yN2KcC6LEJg/cbeOta2QHUBYC8I=";
+    })
+  ];
+
   build-system = [
     setuptools
   ];
