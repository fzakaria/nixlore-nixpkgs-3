From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.packaging: 26.3 -> 26.4
Date: Sat, 19 Dec 2026 20:53:40 +0000
Message-ID: <604794.patch.aafcb16f4fae@nixpkgs.nixlore.dev>
In-Reply-To: <604794@nixpkgs.nixlore.dev>
References: <604794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604794/commits/aafcb16f4fae050026038431d29314db3e6bb2b6
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/pypa/packaging/blob/26.4/CHANGELOG.rst
---
 pkgs/development/python-modules/packaging/default.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/packaging/default.nix b/pkgs/development/python-modules/packaging/default.nix
index a06df5c244d6..060a4cc8d7ba 100644
--- a/pkgs/development/python-modules/packaging/default.nix
+++ b/pkgs/development/python-modules/packaging/default.nix
@@ -7,26 +7,30 @@
   flit-core,
 
   # tests
+  hypothesis,
   packaging,
   pretend,
   pytestCheckHook,
+  tomli-w,
 }:
 
 buildPythonPackage (finalAttrs: {
   pname = "packaging";
-  version = "26.3";
+  version = "26.4";
   pyproject = true;
 
   src = fetchPypi {
     inherit (finalAttrs) pname version;
-    hash = "sha256-lO3CVkJK84di6zEwbu0ovrnw78UKiDdJLJ1v1gBK7Xk=";
+    hash = "sha256-xLZxxB3bm/JuVDw3cjYQ0o+2v3r/xNoXzwSNQZ0sBio=";
   };
 
   nativeBuildInputs = [ flit-core ];
 
   nativeCheckInputs = [
+    hypothesis
     pytestCheckHook
     pretend
+    tomli-w
   ];
 
   pythonImportsCheck = [
