From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.imagesize: 2.0.1 -> 2.0.2
Date: Wed, 30 Dec 2026 03:34:37 +0000
Message-ID: <609260.patch.309970b5e1dd@nixpkgs.nixlore.dev>
In-Reply-To: <609260@nixpkgs.nixlore.dev>
References: <609260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609260/commits/309970b5e1dd855dc5e3b88f426dec9b817544d1
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/shibukawa/imagesize_py/compare/2.0.1...2.0.2

Changelog: https://github.com/shibukawa/imagesize_py/releases/tag/2.0.2
---
 .../development/python-modules/imagesize/default.nix | 12 +++++++-----
 1 file changed, 7 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/imagesize/default.nix b/pkgs/development/python-modules/imagesize/default.nix
index 257e09b27b4c..c9061854d9b1 100644
--- a/pkgs/development/python-modules/imagesize/default.nix
+++ b/pkgs/development/python-modules/imagesize/default.nix
@@ -1,18 +1,20 @@
 {
   lib,
   buildPythonPackage,
-  fetchPypi,
+  fetchFromGitHub,
   setuptools,
 }:
 
 buildPythonPackage (finalAttrs: {
   pname = "imagesize";
-  version = "2.0.1";
+  version = "2.0.2";
   pyproject = true;
 
-  src = fetchPypi {
-    inherit (finalAttrs) pname version;
-    hash = "sha256-srpqTepIen681TJI00dqykSdMNsSot3l4MXKliT9d+U=";
+  src = fetchFromGitHub {
+    owner = "shibukawa";
+    repo = "imagesize_py";
+    tag = finalAttrs.version;
+    hash = "sha256-qjJXqy9DMmlSsp+pwfpu2QnsJJlwSPWGeNCiv1bJz5g=";
   };
 
   build-system = [ setuptools ];
