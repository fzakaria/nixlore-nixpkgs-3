From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.trustme: 1.2.1 -> 1.3.0
Date: Wed, 30 Dec 2026 03:29:50 +0000
Message-ID: <609259.patch.180535c1bef5@nixpkgs.nixlore.dev>
In-Reply-To: <609259@nixpkgs.nixlore.dev>
References: <609259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609259/commits/180535c1bef5aaf716b0066f45a4ec1458497d8f
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/python-trio/trustme/compare/v1.2.1...v1.3.0

Changelog: https://trustme.readthedocs.io/en/latest/#change-history
---
 .../python-modules/trustme/default.nix          | 17 ++++++++++-------
 1 file changed, 10 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/trustme/default.nix b/pkgs/development/python-modules/trustme/default.nix
index 950103d9058e..8d47b117590f 100644
--- a/pkgs/development/python-modules/trustme/default.nix
+++ b/pkgs/development/python-modules/trustme/default.nix
@@ -2,7 +2,7 @@
   lib,
   buildPythonPackage,
   cryptography,
-  fetchPypi,
+  fetchFromGitHub,
   hatchling,
   idna,
   pyopenssl,
@@ -10,14 +10,16 @@
   service-identity,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "trustme";
-  version = "1.2.1";
+  version = "1.3.0";
   pyproject = true;
 
-  src = fetchPypi {
-    inherit pname version;
-    hash = "sha256-ZSi6K7x/LbQfM4JcjdE+Pj650zS6D5CXE8jDE59K5H8=";
+  src = fetchFromGitHub {
+    owner = "python-trio";
+    repo = "trustme";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-frHFg6/gAzopJNKOkdF8K13YQnt9cK8oqmFsov90GQM=";
   };
 
   build-system = [ hatchling ];
@@ -46,5 +48,6 @@ buildPythonPackage rec {
       mit
       asl20
     ];
+    mainProgram = "trustme";
   };
-}
+})
