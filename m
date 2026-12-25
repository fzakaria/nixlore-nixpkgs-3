From: "Florian Brandes" <florian.brandes@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.comicapi: relax deps
Date: Fri, 25 Dec 2026 13:25:42 +0000
Message-ID: <607216.patch.33533e5b6015@nixpkgs.nixlore.dev>
In-Reply-To: <607216@nixpkgs.nixlore.dev>
References: <607216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607216/commits/33533e5b60157b663116b596186e9ebb6bb1987f
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Florian Brandes <florian.brandes@posteo.de>
---
 pkgs/development/python-modules/comicapi/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/comicapi/default.nix b/pkgs/development/python-modules/comicapi/default.nix
index 8cf84687e464..84ea13b7d132 100644
--- a/pkgs/development/python-modules/comicapi/default.nix
+++ b/pkgs/development/python-modules/comicapi/default.nix
@@ -66,6 +66,7 @@ buildPythonPackage rec {
   pythonRelaxDeps = [
     "pycountry"
     "rapidfuzz"
+    "importlib-metadata"
   ];
 
   disabledTests = [
