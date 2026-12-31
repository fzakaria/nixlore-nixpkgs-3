From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 063/100] python3Packages.pymongo: migrate to github
Date: Thu, 31 Dec 2026 11:25:21 +0000
Message-ID: <609787.patch.2c3601666d37@nixpkgs.nixlore.dev>
In-Reply-To: <609787@nixpkgs.nixlore.dev>
References: <609787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609787/commits/2c3601666d377b8adb0bc78b49374a409221fa25
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261231112521.nf-KI32RBbMMboP83rxjS9-VW5dTRCouZZHrUb69a0Y@z>

---
 pkgs/development/python-modules/pymongo/default.nix | 11 ++++++-----
 1 file changed, 6 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/pymongo/default.nix b/pkgs/development/python-modules/pymongo/default.nix
index 2c7d67fc6d2e..99dbffa4c6bd 100644
--- a/pkgs/development/python-modules/pymongo/default.nix
+++ b/pkgs/development/python-modules/pymongo/default.nix
@@ -1,7 +1,7 @@
 {
   lib,
   buildPythonPackage,
-  fetchPypi,
+  fetchFromGitHub,
   hatchling,
   hatch-requirements-txt,
   setuptools,
@@ -21,10 +21,11 @@ buildPythonPackage (finalAttrs: {
   version = "4.19.0";
   pyproject = true;
 
-  src = fetchPypi {
-    inherit (finalAttrs) version;
-    pname = "pymongo";
-    hash = "sha256-PFEN08XZs5LTszu10qWUdYrP6PAm/KZUJT+UfOCvnUA=";
+  src = fetchFromGitHub {
+    owner = "mongodb";
+    repo = "mongo-python-driver";
+    tag = finalAttrs.version;
+    hash = "sha256-erWtO+2/lNUgAkvcXzZ7vhtdrMGyrKad0wk0TQZ8I74=";
   };
 
   build-system = [
