From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.types-tabulate: migrate to finalAttrs
Date: Sat, 19 Dec 2026 15:03:55 +0000
Message-ID: <604694.patch.744e8bfd3e02@nixpkgs.nixlore.dev>
In-Reply-To: <604694@nixpkgs.nixlore.dev>
References: <604694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604694/commits/744e8bfd3e0205d1fd58637d1ae31f7775fde641
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/types-tabulate/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/types-tabulate/default.nix b/pkgs/development/python-modules/types-tabulate/default.nix
index 3e8395a2e728..d99ce378f345 100644
--- a/pkgs/development/python-modules/types-tabulate/default.nix
+++ b/pkgs/development/python-modules/types-tabulate/default.nix
@@ -5,14 +5,14 @@
   setuptools,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "types-tabulate";
   version = "0.10.0.20261217";
   pyproject = true;
 
   src = fetchPypi {
     pname = "types_tabulate";
-    inherit version;
+    inherit (finalAttrs) version;
     hash = "sha256-aW1qWwWfsKIgNYVWhHt6Rgv8cJYmUteBePIuLLdRsws=";
   };
 
@@ -29,4 +29,4 @@ buildPythonPackage rec {
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ jpetrucciani ];
   };
-}
+})
