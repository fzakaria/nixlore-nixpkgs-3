From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.sphinxcontrib-mscgen: 0.6 -> 0.6-unstable-2025-03-08
Date: Mon, 14 Dec 2026 19:46:20 +0000
Message-ID: <602447.patch.2683df708145@nixpkgs.nixlore.dev>
In-Reply-To: <602447@nixpkgs.nixlore.dev>
References: <602447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602447/commits/2683df708145a7c7da434c1eddac19bd0a4a9b2b
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../sphinxcontrib-mscgen/default.nix            | 17 ++++++++++++++---
 1 file changed, 14 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/sphinxcontrib-mscgen/default.nix b/pkgs/development/python-modules/sphinxcontrib-mscgen/default.nix
index edb844721225..2cf17abed511 100644
--- a/pkgs/development/python-modules/sphinxcontrib-mscgen/default.nix
+++ b/pkgs/development/python-modules/sphinxcontrib-mscgen/default.nix
@@ -2,21 +2,32 @@
   lib,
   buildPythonPackage,
   fetchPypi,
+  fetchpatch,
+
+  # Build System
   setuptools,
+
+  # Dependencies
   sphinx,
   mscgen,
 }:
 
 buildPythonPackage (finalAttrs: {
   pname = "sphinxcontrib-mscgen";
-  version = "0.6";
+  version = "0.6-unstable-2025-03-08";
   pyproject = true;
 
   src = fetchPypi {
-    inherit (finalAttrs) pname version;
+    inherit (finalAttrs) pname;
+    version = "0.6";
     hash = "sha256-AXfSWRq3CepT/jNOgHxiYT7vkdKZejPu/LeUqxZ8T5A=";
   };
-
+  patches = [
+    (fetchpatch {
+      url = "https://github.com/sphinx-contrib/mscgen/commit/4dfa974b8b89155649c3e737e753195ae46a8645.patch";
+      hash = "sha256-rFePFrzO5jN9akBGmgeY1TvIX7nhdMiFXEz9gr1f/PQ=";
+    })
+  ];
   build-system = [ setuptools ];
 
   dependencies = [
