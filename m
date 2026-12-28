From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.pylibsrtp: 1.0.0 -> 1.2.0
Date: Mon, 28 Dec 2026 23:17:22 +0000
Message-ID: <608715.patch.7d975a39228e@nixpkgs.nixlore.dev>
In-Reply-To: <608715@nixpkgs.nixlore.dev>
References: <608715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608715/commits/7d975a39228e47b57e61f72597a3f98dc3d3675b
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/aiortc/pylibsrtp/compare/1.0.0...1.2.0
---
 pkgs/development/python-modules/pylibsrtp/default.nix | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/pylibsrtp/default.nix b/pkgs/development/python-modules/pylibsrtp/default.nix
index ae22699c2b1e..184a5726f4b5 100644
--- a/pkgs/development/python-modules/pylibsrtp/default.nix
+++ b/pkgs/development/python-modules/pylibsrtp/default.nix
@@ -11,14 +11,14 @@
 
 buildPythonPackage rec {
   pname = "pylibsrtp";
-  version = "1.0.0";
+  version = "1.2.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "aiortc";
     repo = "pylibsrtp";
     tag = version;
-    hash = "sha256-Q8EyGAJKkq14sqSEMWLB8arKvj/wuALK/XwOZ27F1nQ=";
+    hash = "sha256-Q3JAiQnEyxS7+5rlEhHYIgo19msWxhB2LNeGlTuLt/Y=";
   };
 
   build-system = [
@@ -27,12 +27,15 @@ buildPythonPackage rec {
 
   dependencies = [
     cffi
+  ];
+
+  buildInputs = [
     srtp
     openssl
   ];
 
   nativeCheckInputs = [ pytestCheckHook ];
-  doCheck = true;
+
   pythonImportsCheck = [
     "pylibsrtp"
   ];
