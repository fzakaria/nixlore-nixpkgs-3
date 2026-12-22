From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] python3Packages.pymongo: migrate to finalAttrs
Date: Tue, 22 Dec 2026 20:02:20 +0000
Message-ID: <606098.patch.77da53df8e2d@nixpkgs.nixlore.dev>
In-Reply-To: <606098@nixpkgs.nixlore.dev>
References: <606098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606098/commits/77da53df8e2d9633491c37fa42525f6331b9607b
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pymongo/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/pymongo/default.nix b/pkgs/development/python-modules/pymongo/default.nix
index 4ffdd08f8b1e..2c7d67fc6d2e 100644
--- a/pkgs/development/python-modules/pymongo/default.nix
+++ b/pkgs/development/python-modules/pymongo/default.nix
@@ -16,13 +16,13 @@
   pymongo-inmemory,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "pymongo";
   version = "4.19.0";
   pyproject = true;
 
   src = fetchPypi {
-    inherit version;
+    inherit (finalAttrs) version;
     pname = "pymongo";
     hash = "sha256-PFEN08XZs5LTszu10qWUdYrP6PAm/KZUJT+UfOCvnUA=";
   };
@@ -57,4 +57,4 @@ buildPythonPackage rec {
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ sarahec ];
   };
-}
+})
