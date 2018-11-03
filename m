From: "Jethro Kuan" <jethrokuan95@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/10] remove tests
Date: Sat, 03 Nov 2018 09:26:50 +0000
Message-ID: <49676.patch.1faa23fb5fb5@nixpkgs.nixlore.dev>
In-Reply-To: <49676@nixpkgs.nixlore.dev>
References: <49676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49676/commits/1faa23fb5fb5ecf0d751b4830215bae57ac626f2
X-GitHub-Login: jethrokuan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

PyPI archive does not contain tests
---
 pkgs/development/python-modules/gin-config/default.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/gin-config/default.nix b/pkgs/development/python-modules/gin-config/default.nix
index 49311fae9e83..97388c661fe6 100644
--- a/pkgs/development/python-modules/gin-config/default.nix
+++ b/pkgs/development/python-modules/gin-config/default.nix
@@ -4,7 +4,6 @@
 , six
 , enum34
 , absl-py
-, tensorflow
 }:
 
 buildPythonPackage rec {
@@ -18,7 +17,9 @@ buildPythonPackage rec {
   };
 
   propogatedBuildInputs = [ six enum34 ];
-  checkInputs = [ absl-py tensorflow ];
+
+  # PyPI archive does not ship with tests
+  doCheck= false;
 
   meta = with lib; {
     homepage = https://github.com/google/gin-config;
