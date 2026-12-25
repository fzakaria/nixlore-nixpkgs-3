From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.ytmusicapi: use finalAttrs
Date: Fri, 25 Dec 2026 21:22:45 +0000
Message-ID: <607402.patch.867b08a20612@nixpkgs.nixlore.dev>
In-Reply-To: <607402@nixpkgs.nixlore.dev>
References: <607402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607402/commits/867b08a206120fd68284464fdfb7ff281597e051
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/ytmusicapi/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/ytmusicapi/default.nix b/pkgs/development/python-modules/ytmusicapi/default.nix
index 56cd68b20e17..87d82b338f09 100644
--- a/pkgs/development/python-modules/ytmusicapi/default.nix
+++ b/pkgs/development/python-modules/ytmusicapi/default.nix
@@ -6,7 +6,7 @@
   setuptools-scm,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "ytmusicapi";
   version = "1.12.5";
   pyproject = true;
@@ -14,7 +14,7 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "sigma67";
     repo = "ytmusicapi";
-    tag = version;
+    tag = finalAttrs.version;
     hash = "sha256-pygSoSJ5rN/P+qzF5CA0d6oDhZO1vScSfNd7OqfsB6k=";
   };
 
@@ -29,9 +29,9 @@ buildPythonPackage rec {
   meta = {
     description = "Python API for YouTube Music";
     homepage = "https://github.com/sigma67/ytmusicapi";
-    changelog = "https://github.com/sigma67/ytmusicapi/releases/tag/${src.tag}";
+    changelog = "https://github.com/sigma67/ytmusicapi/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ dotlambda ];
     mainProgram = "ytmusicapi";
   };
-}
+})
