From: =?utf-8?q?Sebasti=C3=A1n_Mancilla?= <smancill@smancill.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.chess: modernize
Date: Tue, 29 Dec 2026 03:27:51 +0000
Message-ID: <608791.patch.9bb022e36850@nixpkgs.nixlore.dev>
In-Reply-To: <608791@nixpkgs.nixlore.dev>
References: <608791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608791/commits/9bb022e36850d5804c257f0c7fd3fe4062bcf4bd
X-GitHub-Login: smancill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/chess/default.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/chess/default.nix b/pkgs/development/python-modules/chess/default.nix
index c02828fc7c02..a8b162008542 100644
--- a/pkgs/development/python-modules/chess/default.nix
+++ b/pkgs/development/python-modules/chess/default.nix
@@ -6,15 +6,15 @@
   pytestCheckHook,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "chess";
   version = "1.11.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "niklasf";
-    repo = "python-${pname}";
-    tag = "v${version}";
+    repo = "python-chess";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-8LOp4HQI9UOdaj4/jwd79ftdnaO4HtzMVf1cwcYFCiA=";
   };
 
@@ -29,8 +29,8 @@ buildPythonPackage rec {
   meta = {
     description = "Chess library with move generation, move validation, and support for common formats";
     homepage = "https://github.com/niklasf/python-chess";
-    changelog = "https://github.com/niklasf/python-chess/blob/${src.tag}/CHANGELOG.rst";
+    changelog = "https://github.com/niklasf/python-chess/blob/${finalAttrs.src.tag}/CHANGELOG.rst";
     license = lib.licenses.gpl3Plus;
     maintainers = with lib.maintainers; [ smancill ];
   };
-}
+})
