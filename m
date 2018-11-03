From: "Jethro Kuan" <jethrokuan95@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/10] add option to build without Tensorflow
Date: Sat, 03 Nov 2018 09:26:46 +0000
Message-ID: <49676.patch.b0dcf26fd702@nixpkgs.nixlore.dev>
In-Reply-To: <49676@nixpkgs.nixlore.dev>
References: <49676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49676/commits/b0dcf26fd7025f28d0fac2b82639b1258a88c306
X-GitHub-Login: jethrokuan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/gin-config/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/gin-config/default.nix b/pkgs/development/python-modules/gin-config/default.nix
index 9203a6cf33ad..d1852a1392af 100644
--- a/pkgs/development/python-modules/gin-config/default.nix
+++ b/pkgs/development/python-modules/gin-config/default.nix
@@ -5,6 +5,7 @@
 , enum34
 , absl-py
 , tensorflow
+, withTensorflow ? true
 }:
 
 buildPythonPackage rec {
@@ -17,7 +18,7 @@ buildPythonPackage rec {
 
   };
 
-  buildInputs = [ six enum34 tensorflow ];
+  propogatedBuildInputs = [ six enum34 ] + lib.optional withTensorflow tensorflow;
   checkInputs = [ absl-py tensorflow ];
 
   meta = with lib; {
