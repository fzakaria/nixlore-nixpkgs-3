From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.karton-yaramatcher: fix build
Date: Tue, 29 Dec 2026 21:41:48 +0000
Message-ID: <609138.patch.85804da95f7e@nixpkgs.nixlore.dev>
In-Reply-To: <609138@nixpkgs.nixlore.dev>
References: <609138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609138/commits/85804da95f7e1bebb8cb6c1e5a31d0aedd615c18
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/karton-yaramatcher/default.nix        | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/karton-yaramatcher/default.nix b/pkgs/development/python-modules/karton-yaramatcher/default.nix
index a0e6c39a8759..c579dbaad25b 100644
--- a/pkgs/development/python-modules/karton-yaramatcher/default.nix
+++ b/pkgs/development/python-modules/karton-yaramatcher/default.nix
@@ -4,6 +4,8 @@
   fetchFromGitHub,
   fetchpatch2,
   karton-core,
+  packaging,
+  setuptools,
   unittestCheckHook,
   yara-python,
 }:
@@ -11,7 +13,7 @@
 buildPythonPackage (finalAttrs: {
   pname = "karton-yaramatcher";
   version = "1.3.0";
-  format = "setuptools";
+  pyproject = true;
 
   src = fetchFromGitHub {
     owner = "CERT-Polska";
@@ -32,8 +34,11 @@ buildPythonPackage (finalAttrs: {
 
   pythonRelaxDeps = [ "karton-core" ];
 
-  propagatedBuildInputs = [
+  build-system = [ setuptools ];
+
+  dependencies = [
     karton-core
+    packaging
     yara-python
   ];
 
