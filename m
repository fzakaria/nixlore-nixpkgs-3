From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 060/100] python3Packages.jsonpath-ng: use finalAttrs
Date: Thu, 31 Dec 2026 11:25:18 +0000
Message-ID: <609787.patch.c175f507e625@nixpkgs.nixlore.dev>
In-Reply-To: <609787@nixpkgs.nixlore.dev>
References: <609787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609787/commits/c175f507e625ac67137895d6d39c43995883852b
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261231112518.d7u0RC5rIw9ULQkvH7mdQYk70RK0LnyEFe1cvYtwbKg@z>

---
 pkgs/development/python-modules/jsonpath-ng/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/jsonpath-ng/default.nix b/pkgs/development/python-modules/jsonpath-ng/default.nix
index 6005b629711e..642fd7c67fa4 100644
--- a/pkgs/development/python-modules/jsonpath-ng/default.nix
+++ b/pkgs/development/python-modules/jsonpath-ng/default.nix
@@ -9,7 +9,7 @@
   pyyaml,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "jsonpath-ng";
   version = "1.18.0";
   pyproject = true;
@@ -17,7 +17,7 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "jsonpath-ng";
     repo = "jsonpath-ng";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-Oufb+rNfDQSmVwQ5FjqFFVQEAyLrnM4Uw/dhQmPGd6w=";
   };
 
@@ -39,9 +39,9 @@ buildPythonPackage rec {
   meta = {
     description = "JSONPath implementation";
     homepage = "https://github.com/jsonpath-ng/jsonpath-ng";
-    changelog = "https://github.com/jsonpath-ng/jsonpath-ng/blob/v${version}/CHANGELOG.rst";
+    changelog = "https://github.com/jsonpath-ng/jsonpath-ng/blob/${finalAttrs.src.tag}/CHANGELOG.rst";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ fab ];
     mainProgram = "jsonpath_ng";
   };
-}
+})
