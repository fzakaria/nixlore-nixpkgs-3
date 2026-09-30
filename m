From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/21] python3Packages.audible: 0.10.0 -> 0.13.1
Date: Wed, 30 Sep 2026 16:36:34 +0000
Message-ID: <568727.patch.3ec77b73c892@nixpkgs.nixlore.dev>
In-Reply-To: <568727@nixpkgs.nixlore.dev>
References: <568727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568727/commits/3ec77b73c892c3aaa04634e4458caad1745061cd
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260930163634.aRfvyEPPuSgZ_IWk5As4d4DGltlgiZDstM6lbKf7Eus@z>

Diff: https://github.com/mkb79/Audible/compare/v0.10.0...v0.13.1
---
 .../python-modules/audible/default.nix        | 24 +++++++++++++------
 1 file changed, 17 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/audible/default.nix b/pkgs/development/python-modules/audible/default.nix
index d7fcc4646f15..671595b9e35e 100644
--- a/pkgs/development/python-modules/audible/default.nix
+++ b/pkgs/development/python-modules/audible/default.nix
@@ -4,7 +4,7 @@
   buildPythonPackage,
 
   # build-system
-  poetry-core,
+  hatchling,
 
   # dependencies
   beautifulsoup4,
@@ -12,36 +12,46 @@
   pbkdf2,
   pillow,
   pyaes,
+  pyasn1,
   rsa,
 
   # test dependencies
+  git-cliff,
+  gitMinimal,
   pytestCheckHook,
 }:
 
 buildPythonPackage rec {
   pname = "audible";
-  version = "0.10.0";
+  version = "0.13.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "mkb79";
     repo = "Audible";
     tag = "v${version}";
-    hash = "sha256-ILGhjuPIxpRxu/dVDmz531FUgMWosk4P+onPJltuPIs=";
+    hash = "sha256-fXy9DNDguZgVklm8oG0iP9gaFfFGsjTdUpFMBt2arUc=";
   };
 
-  nativeBuildInputs = [ poetry-core ];
+  pythonRelaxDeps = [ "rsa" ];
 
-  propagatedBuildInputs = [
-    pillow
+  build-system = [ hatchling ];
+
+  dependencies = [
     beautifulsoup4
     httpx
     pbkdf2
+    pillow
     pyaes
+    pyasn1
     rsa
   ];
 
-  nativeCheckInputs = [ pytestCheckHook ];
+  nativeCheckInputs = [
+    git-cliff
+    gitMinimal
+    pytestCheckHook
+  ];
 
   pythonImportsCheck = [ "audible" ];
 
