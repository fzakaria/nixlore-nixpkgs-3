From: "Jethro Kuan" <jethrokuan95@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/10] remove withTensorflow option
Date: Sat, 03 Nov 2018 09:26:48 +0000
Message-ID: <49676.patch.1d761404f1ff@nixpkgs.nixlore.dev>
In-Reply-To: <49676@nixpkgs.nixlore.dev>
References: <49676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49676/commits/1d761404f1ff58662649aa6bfca8c5fce5d6e90b
X-GitHub-Login: jethrokuan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/gin-config/default.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/gin-config/default.nix b/pkgs/development/python-modules/gin-config/default.nix
index 70e79eeebbb6..30dd14390c95 100644
--- a/pkgs/development/python-modules/gin-config/default.nix
+++ b/pkgs/development/python-modules/gin-config/default.nix
@@ -5,7 +5,6 @@
 , enum34
 , absl-py
 , tensorflow
-, withTensorflow ? true
 }:
 
 buildPythonPackage rec {
@@ -18,7 +17,7 @@ buildPythonPackage rec {
 
   };
 
-  propogatedBuildInputs = [ six enum34 ] ++ lib.optional withTensorflow tensorflow;
+  propogatedBuildInputs = [ six enum34 tensorflow ];
   checkInputs = [ absl-py tensorflow ];
 
   meta = with lib; {
