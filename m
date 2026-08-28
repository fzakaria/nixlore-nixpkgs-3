From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 040/100] koodousfinder: fix build
Date: Fri, 28 Aug 2026 20:55:06 +0000
Message-ID: <557507.patch.015277410843@nixpkgs.nixlore.dev>
In-Reply-To: <557507@nixpkgs.nixlore.dev>
References: <557507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557507/commits/0152774108437592318e3ef97b187ad085837163
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260828205506.dwaJJTUcNApvGxDaqNjcM0uWNGlth_u6WnLbLKuEsk8@z>

---
 pkgs/by-name/ko/koodousfinder/package.nix | 16 +++++++++-------
 1 file changed, 9 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/ko/koodousfinder/package.nix b/pkgs/by-name/ko/koodousfinder/package.nix
index 04e783bf5f07..463deae2ae1a 100644
--- a/pkgs/by-name/ko/koodousfinder/package.nix
+++ b/pkgs/by-name/ko/koodousfinder/package.nix
@@ -4,7 +4,7 @@
   fetchFromGitHub,
 }:
 
-python3.pkgs.buildPythonApplication {
+python3.pkgs.buildPythonApplication (finalAttrs: {
   pname = "koodousfinder";
   version = "0.3.0";
   pyproject = true;
@@ -12,10 +12,8 @@ python3.pkgs.buildPythonApplication {
   src = fetchFromGitHub {
     owner = "HuntDownProject";
     repo = "KoodousFinder";
-    # Not properly tagged, https://github.com/HuntDownProject/KoodousFinder/issues/7
-    #tag = "v${version}";
-    rev = "d9dab5572f44e5cd45c04e6fcda38956897855d1";
-    hash = "sha256-skCbt2lDKgSyZdHY3WImbr6CF0icrDPTIXNV1736gKk=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-u7NHwscBs4eLxzTJI6sV5PLhV2p2hR6B/RTOKgPzGT8=";
   };
 
   pythonRelaxDeps = [ "keyring" ];
@@ -24,7 +22,9 @@ python3.pkgs.buildPythonApplication {
 
   dependencies = with python3.pkgs; [
     keyring
+    pydantic
     requests
+    stix2
   ];
 
   # Project has no tests, re-check with next release
@@ -33,9 +33,11 @@ python3.pkgs.buildPythonApplication {
   pythonImportsCheck = [ "koodousfinder" ];
 
   meta = {
-    description = "Tool to allows users to search for and analyze Android apps";
+    description = "Tool that allows users to search for and analyze Android apps";
     homepage = "https://github.com/HuntDownProject/KoodousFinder";
+    changelog = "https://github.com/HuntDownProject/KoodousFinder/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ fab ];
+    mainProgram = "koodousfinder";
   };
-}
+})
