From: "whispers" <vcs@whispers.systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.bottleneck: fetch sources from github
Date: Thu, 31 Dec 2026 15:08:42 +0000
Message-ID: <609860.patch.bf6696f760e5@nixpkgs.nixlore.dev>
In-Reply-To: <609860@nixpkgs.nixlore.dev>
References: <609860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609860/commits/bf6696f760e5a6616c22fe1718cb423fe0d72a58
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/python-modules/bottleneck/default.nix | 11 ++++++-----
 1 file changed, 6 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/bottleneck/default.nix b/pkgs/development/python-modules/bottleneck/default.nix
index 8f0f7c68162e..850943939298 100644
--- a/pkgs/development/python-modules/bottleneck/default.nix
+++ b/pkgs/development/python-modules/bottleneck/default.nix
@@ -1,12 +1,11 @@
 {
   lib,
   buildPythonPackage,
-  fetchPypi,
+  fetchFromGitHub,
   setuptools,
   versioneer,
   numpy,
   pytestCheckHook,
-  python,
 }:
 
 buildPythonPackage (finalAttrs: {
@@ -14,9 +13,11 @@ buildPythonPackage (finalAttrs: {
   version = "1.6.0";
   pyproject = true;
 
-  src = fetchPypi {
-    inherit (finalAttrs) pname version;
-    hash = "sha256-Ao1G7ksCWtmrTXmSQROBb4JfYrF7h8nh0NjOFEpKDjE=";
+  src = fetchFromGitHub {
+    owner = "pydata";
+    repo = "bottleneck";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-tQ/u7oEcE92P2OoLFPNgc/YwLb/1rN9jbPgMwONkeLY=";
   };
 
   build-system = [
