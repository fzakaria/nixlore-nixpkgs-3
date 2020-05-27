From: "Markus S. Wamser" <github-dev@mail2013.wamser.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] pythonPackages.svgwrite: remove pyparsing from dependencies
Date: Wed, 27 May 2020 09:46:50 +0000
Message-ID: <89009.patch.c9e0014c2174@nixpkgs.nixlore.dev>
In-Reply-To: <89009@nixpkgs.nixlore.dev>
References: <89009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89009/commits/c9e0014c21746e7d866911a5e8b090f18c3c0921
X-GitHub-Login: wamserma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/svgwrite/default.nix | 7 +------
 1 file changed, 1 insertion(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/svgwrite/default.nix b/pkgs/development/python-modules/svgwrite/default.nix
index 29c7ab697935..7799583f8dcf 100644
--- a/pkgs/development/python-modules/svgwrite/default.nix
+++ b/pkgs/development/python-modules/svgwrite/default.nix
@@ -3,7 +3,6 @@
 , fetchFromGitHub
 , isPy3k
 , pythonOlder
-, pyparsing
 , pytest
 }:
 
@@ -19,11 +18,7 @@ buildPythonPackage rec {
   };
 
   # svgwrite requires Python 3.6 or newer
-  disabled = !isPy3k || pythonOlder "3.6";
-
-  propagatedBuildInputs = [
-    pyparsing
-  ];
+  disabled = pythonOlder "3.6";
 
   checkInputs = [
     pytest
