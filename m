From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/19] python3Packages.aiovodafone: 3.3.14 -> 3.3.15
Date: Sat, 19 Dec 2026 22:23:40 +0000
Message-ID: <604828.patch.beda4ab24a4c@nixpkgs.nixlore.dev>
In-Reply-To: <604828@nixpkgs.nixlore.dev>
References: <604828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604828/commits/beda4ab24a4c4a49b589c38e7abaf7ed9fce0af5
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261219222340.pAba1qLDb5dNjhOgR2YpDOtyKjkyzZph_VxUifmexMI@z>

Diff: https://github.com/chemelli74/aiovodafone/compare/v3.3.14...v3.3.15

Changelog: https://github.com/chemelli74/aiovodafone/blob/v3.3.15/CHANGELOG.md
---
 pkgs/development/python-modules/aiovodafone/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/aiovodafone/default.nix b/pkgs/development/python-modules/aiovodafone/default.nix
index 98eebff6734f..89fceb7635f8 100644
--- a/pkgs/development/python-modules/aiovodafone/default.nix
+++ b/pkgs/development/python-modules/aiovodafone/default.nix
@@ -4,7 +4,7 @@
   beautifulsoup4,
   buildPythonPackage,
   fetchFromGitHub,
-  orjson,
+  meteorjson,
   pycryptodome,
   pytest-cov-stub,
   pytestCheckHook,
@@ -14,14 +14,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "aiovodafone";
-  version = "3.3.14";
+  version = "3.3.15";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "chemelli74";
     repo = "aiovodafone";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-pzEqiQvc3B4izPRbssEJoo3Kuwp7RSy2fOSP13l1xIw=";
+    hash = "sha256-v0rwYm2QI+JvXT7jtNsSod6BFLGKJFrtPCj41iVD0pk=";
   };
 
   postPatch = ''
@@ -37,7 +37,7 @@ buildPythonPackage (finalAttrs: {
   dependencies = [
     aiohttp
     beautifulsoup4
-    orjson
+    meteorjson
     pycryptodome
     segno
   ];
