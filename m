From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.pylibsrtp: use finalAttrs
Date: Mon, 28 Dec 2026 23:17:23 +0000
Message-ID: <608715.patch.e132952b7add@nixpkgs.nixlore.dev>
In-Reply-To: <608715@nixpkgs.nixlore.dev>
References: <608715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608715/commits/e132952b7add9751d1a64e6d51d778d6cd29d4a6
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pylibsrtp/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/pylibsrtp/default.nix b/pkgs/development/python-modules/pylibsrtp/default.nix
index 184a5726f4b5..2e50a65a4bf8 100644
--- a/pkgs/development/python-modules/pylibsrtp/default.nix
+++ b/pkgs/development/python-modules/pylibsrtp/default.nix
@@ -9,7 +9,7 @@
   pytestCheckHook,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "pylibsrtp";
   version = "1.2.0";
   pyproject = true;
@@ -17,7 +17,7 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "aiortc";
     repo = "pylibsrtp";
-    tag = version;
+    tag = finalAttrs.version;
     hash = "sha256-Q3JAiQnEyxS7+5rlEhHYIgo19msWxhB2LNeGlTuLt/Y=";
   };
 
@@ -46,4 +46,4 @@ buildPythonPackage rec {
     license = lib.licenses.bsd3;
     maintainers = with lib.maintainers; [ gesperon ];
   };
-}
+})
