From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 057/100] python3Packages.awscrt: 0.38.1 -> 0.38.3
Date: Sat, 12 Dec 2026 15:20:09 +0000
Message-ID: <601400.patch.3a28bf7fc915@nixpkgs.nixlore.dev>
In-Reply-To: <601400@nixpkgs.nixlore.dev>
References: <601400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601400/commits/3a28bf7fc9155084956aaf77d9b750d782a2c1d8
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261212152009.Tq3ZRR75A8Iip8QHY7Sstj94UrE8c1czRD9nafEj-Ks@z>

Diff: https://github.com/awslabs/aws-crt-python/compare/v0.38.1...v0.38.3

Changelog: https://github.com/awslabs/aws-crt-python/releases/tag/v0.38.3
---
 .../development/python-modules/awscrt/default.nix | 15 ++++++++++-----
 1 file changed, 10 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/awscrt/default.nix b/pkgs/development/python-modules/awscrt/default.nix
index 2f67adbb6f9a..fcf057fe3738 100644
--- a/pkgs/development/python-modules/awscrt/default.nix
+++ b/pkgs/development/python-modules/awscrt/default.nix
@@ -1,7 +1,7 @@
 {
   lib,
   buildPythonPackage,
-  fetchPypi,
+  fetchFromGitHub,
   setuptools,
   aws-c-auth,
   aws-c-cal,
@@ -19,15 +19,20 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "awscrt";
-  version = "0.38.1";
+  version = "0.38.3";
   pyproject = true;
 
-  src = fetchPypi {
-    inherit (finalAttrs) pname version;
-    hash = "sha256-Dc6/qnDPB5EzzSNSEZ49Bem4yh0WIXNs+1TAPz1f7w8=";
+  src = fetchFromGitHub {
+    owner = "awslabs";
+    repo = "aws-crt-python";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-FdVbYVs+fMLFo8y/MKnxoMaizCHUm8Tn1wku84NvGFE=";
   };
 
   postPatch = ''
+    substituteInPlace awscrt/__init__.py \
+      --replace-fail "__version__ = '1.0.0.dev0'" "__version__ = '${finalAttrs.version}'"
+
     substituteInPlace setup.py \
       --replace-fail "libname='crypto'" "libname='crypto-awslc'"
   '';
