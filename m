From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.objexplore: 1.6.2 -> 1.7.0
Date: Thu, 24 Dec 2026 22:09:04 +0000
Message-ID: <607064.patch.fe6a7c7f6018@nixpkgs.nixlore.dev>
In-Reply-To: <607064@nixpkgs.nixlore.dev>
References: <607064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607064/commits/fe6a7c7f6018d740b962c9ff9258f17ddba3b62e
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261224220904.bkQYoZr0iU6nB5YENBNcdIdqq08xfmokzMMWdqYF2EY@z>

https://github.com/kylepollina/objexplore/releases/tag/v1.7.0
---
 .../python-modules/objexplore/default.nix          | 14 ++++++--------
 1 file changed, 6 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/python-modules/objexplore/default.nix b/pkgs/development/python-modules/objexplore/default.nix
index 7e42cbe74a6d..16d6a062c9da 100644
--- a/pkgs/development/python-modules/objexplore/default.nix
+++ b/pkgs/development/python-modules/objexplore/default.nix
@@ -2,25 +2,23 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
-  setuptools,
+  hatchling,
   blessed,
   rich,
   pytestCheckHook,
   pandas,
 }:
 
-buildPythonPackage {
+buildPythonPackage rec {
   pname = "objexplore";
-  version = "1.6.2";
+  version = "1.7.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "kylepollina";
     repo = "objexplore";
-    # tags for >1.5.4 are not availables on github
-    # see: https://github.com/kylepollina/objexplore/issues/25
-    rev = "3c2196d26e5a873eed0a694cddca66352ea7c81e";
-    hash = "sha256-BgeuRRuvbB4p99mwCjNxm3hYEZuGua8x2GdoVssQ7eI=";
+    tag = "v${version}";
+    hash = "sha256-dd4ByjSKikYQuegM0VBECzq87Wi1a5IH3PS3AX4dxVQ=";
   };
 
   pythonRelaxDeps = [
@@ -28,7 +26,7 @@ buildPythonPackage {
     "rich"
   ];
 
-  build-system = [ setuptools ];
+  build-system = [ hatchling ];
 
   dependencies = [
     blessed
