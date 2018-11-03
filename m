From: "Jethro Kuan" <jethrokuan95@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/10] don't propogate tensorflow
Date: Sat, 03 Nov 2018 09:26:49 +0000
Message-ID: <49676.patch.d7e15373d063@nixpkgs.nixlore.dev>
In-Reply-To: <49676@nixpkgs.nixlore.dev>
References: <49676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49676/commits/d7e15373d063033603fb258becdc6ca17cecf3bf
X-GitHub-Login: jethrokuan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/gin-config/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/gin-config/default.nix b/pkgs/development/python-modules/gin-config/default.nix
index 30dd14390c95..49311fae9e83 100644
--- a/pkgs/development/python-modules/gin-config/default.nix
+++ b/pkgs/development/python-modules/gin-config/default.nix
@@ -17,7 +17,7 @@ buildPythonPackage rec {
 
   };
 
-  propogatedBuildInputs = [ six enum34 tensorflow ];
+  propogatedBuildInputs = [ six enum34 ];
   checkInputs = [ absl-py tensorflow ];
 
   meta = with lib; {
