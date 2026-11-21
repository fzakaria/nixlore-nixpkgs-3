From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 022/100] python3Packages.sphinxcontrib-mscgen: 0.6 -> 0.6-unstable-2025-03-08
Date: Sat, 21 Nov 2026 12:31:42 +0000
Message-ID: <591265.patch.bac03353b536@nixpkgs.nixlore.dev>
In-Reply-To: <591265@nixpkgs.nixlore.dev>
References: <591265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591265/commits/bac03353b536a9d051c3640cf01c9be6226eb651
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../sphinxcontrib-mscgen/default.nix          | 25 ++++++++++++++++---
 1 file changed, 22 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/sphinxcontrib-mscgen/default.nix b/pkgs/development/python-modules/sphinxcontrib-mscgen/default.nix
index edb844721225..83dd0703e6e1 100644
--- a/pkgs/development/python-modules/sphinxcontrib-mscgen/default.nix
+++ b/pkgs/development/python-modules/sphinxcontrib-mscgen/default.nix
@@ -2,21 +2,40 @@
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
+    # Since 2014 all builders have had the `imgpath` property, resulting in
+    # the `if hasattr(self.builder, 'imgpath'):` check being invalid.
+    # https://github.com/sphinx-doc/sphinx/commit/1e63f34d2eb553262ba068e1a21a29f022a7b9e4
+    # Place outputs in the same location regardless of the output format, and
+    # use the `format` variable directly when determing whether we need to go
+    # through the intermediate `.eps` file format.
+    #
+    # TODO: Remove this patch at the next point release
+    (fetchpatch {
+      url = "https://github.com/sphinx-contrib/mscgen/commit/4dfa974b8b89155649c3e737e753195ae46a8645.patch";
+      hash = "sha256-rFePFrzO5jN9akBGmgeY1TvIX7nhdMiFXEz9gr1f/PQ=";
+    })
+  ];
   build-system = [ setuptools ];
 
   dependencies = [
