From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.sismic: 1.6.11 -> 1.7.0
Date: Thu, 17 Dec 2026 09:36:02 +0000
Message-ID: <603605.patch.79e8cf236582@nixpkgs.nixlore.dev>
In-Reply-To: <603605@nixpkgs.nixlore.dev>
References: <603605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603605/commits/79e8cf2365826c738d0d7c722af2a4382f7ba66c
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/AlexandreDecan/sismic/compare/1.6.11...1.7.0

Changelog: https://github.com/AlexandreDecan/sismic/releases/tag/1.7.0
---
 pkgs/development/python-modules/sismic/default.nix | 10 ++++------
 1 file changed, 4 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/sismic/default.nix b/pkgs/development/python-modules/sismic/default.nix
index 12417193fbbf..ee05e6934dec 100644
--- a/pkgs/development/python-modules/sismic/default.nix
+++ b/pkgs/development/python-modules/sismic/default.nix
@@ -2,7 +2,7 @@
   lib,
   fetchFromGitHub,
   buildPythonPackage,
-  setuptools,
+  uv-build,
   behave,
   ruamel-yaml,
   schema,
@@ -11,24 +11,22 @@
 }:
 
 let
-  version = "1.6.11";
+  version = "1.7.0";
 in
 buildPythonPackage rec {
   pname = "sismic";
   inherit version;
   pyproject = true;
 
-  build-system = [ setuptools ];
+  build-system = [ uv-build ];
 
   src = fetchFromGitHub {
     owner = "AlexandreDecan";
     repo = "sismic";
     tag = version;
-    hash = "sha256-MD8SN3xPY1YtonogVasZZoHLADm1GU5AARSFY7ZwVPU=";
+    hash = "sha256-eMwlYJgby+tVYbxiutHNmBc4mA5ddiAvn/X0JtQV7YI=";
   };
 
-  pythonRelaxDeps = [ "behave" ];
-
   dependencies = [
     behave
     ruamel-yaml
