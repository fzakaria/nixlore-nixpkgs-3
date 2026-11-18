From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] python3Packages.flax: fix jax 0.12.2
Date: Wed, 18 Nov 2026 14:23:49 +0000
Message-ID: <589937.patch.8776cc53202a@nixpkgs.nixlore.dev>
In-Reply-To: <589937@nixpkgs.nixlore.dev>
References: <589937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589937/commits/8776cc53202acd27d506304469db49eaa8aaa347
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: OpenCode (mistral-5-flash)
---
 pkgs/development/python-modules/flax/default.nix | 16 +++++++++++++++-
 1 file changed, 15 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/flax/default.nix b/pkgs/development/python-modules/flax/default.nix
index 8d2c33326ded..0f1515ddf56a 100644
--- a/pkgs/development/python-modules/flax/default.nix
+++ b/pkgs/development/python-modules/flax/default.nix
@@ -3,6 +3,7 @@
   stdenv,
   buildPythonPackage,
   fetchFromGitHub,
+  fetchpatch,
 
   # build-system
   setuptools,
@@ -47,6 +48,16 @@ buildPythonPackage (finalAttrs: {
     hash = "sha256-ERyzGKGu/8Cj5pPwiRatNOACPfwDiwjeqnBWkcnLD4k=";
   };
 
+  patches = [
+    # Fix NNX with jax>=0.12.2; merged upstream after v0.12.12:
+    # https://github.com/google/flax/pull/5640
+    (fetchpatch {
+      name = "fix-nnx-jax-0.12.2.patch";
+      url = "https://github.com/google/flax/commit/b3243f77ac3bb4a83c490357ff8a6b0444836adb.patch";
+      hash = "sha256-PzHmmVmQtVBsd5gqB+3k4GGj6nPoxKSURTqO3QN8fSs=";
+    })
+  ];
+
   build-system = [
     setuptools
     setuptools-scm
@@ -66,7 +77,10 @@ buildPythonPackage (finalAttrs: {
     typing-extensions
   ];
 
-  pythonImportsCheck = [ "flax" ];
+  pythonImportsCheck = [
+    "flax"
+    "flax.nnx"
+  ];
 
   nativeCheckInputs = [
     cloudpickle
