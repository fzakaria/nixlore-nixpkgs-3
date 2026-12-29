From: =?utf-8?q?Sebasti=C3=A1n_Mancilla?= <smancill@smancill.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.chess: 1.11.2 -> 2.1.0
Date: Tue, 29 Dec 2026 03:27:52 +0000
Message-ID: <608791.patch.9a381f938786@nixpkgs.nixlore.dev>
In-Reply-To: <608791@nixpkgs.nixlore.dev>
References: <608791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608791/commits/9a381f93878660653a146fb2e1206c58237b558e
X-GitHub-Login: smancill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/chess/default.nix | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/chess/default.nix b/pkgs/development/python-modules/chess/default.nix
index a8b162008542..c6b82c2b8f5b 100644
--- a/pkgs/development/python-modules/chess/default.nix
+++ b/pkgs/development/python-modules/chess/default.nix
@@ -8,14 +8,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "chess";
-  version = "1.11.2";
+  version = "2.1.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "niklasf";
     repo = "python-chess";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-8LOp4HQI9UOdaj4/jwd79ftdnaO4HtzMVf1cwcYFCiA=";
+    hash = "sha256-5YY958zPbnkBX8ga93F+8SucPZ5JWXaI+B9/9YhIDMk=";
   };
 
   build-system = [ setuptools ];
@@ -24,8 +24,6 @@ buildPythonPackage (finalAttrs: {
 
   nativeCheckInputs = [ pytestCheckHook ];
 
-  enabledTestPaths = [ "test.py" ];
-
   meta = {
     description = "Chess library with move generation, move validation, and support for common formats";
     homepage = "https://github.com/niklasf/python-chess";
