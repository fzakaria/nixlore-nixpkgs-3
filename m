From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/10] fix eval
Date: Sat, 03 Nov 2018 09:26:47 +0000
Message-ID: <49676.patch.6630e57090e3@nixpkgs.nixlore.dev>
In-Reply-To: <49676@nixpkgs.nixlore.dev>
References: <49676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49676/commits/6630e57090e389bd311058719ef148f3cc5ad5d0
X-GitHub-Login: jethrokuan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/gin-config/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/gin-config/default.nix b/pkgs/development/python-modules/gin-config/default.nix
index d1852a1392af..70e79eeebbb6 100644
--- a/pkgs/development/python-modules/gin-config/default.nix
+++ b/pkgs/development/python-modules/gin-config/default.nix
@@ -18,7 +18,7 @@ buildPythonPackage rec {
 
   };
 
-  propogatedBuildInputs = [ six enum34 ] + lib.optional withTensorflow tensorflow;
+  propogatedBuildInputs = [ six enum34 ] ++ lib.optional withTensorflow tensorflow;
   checkInputs = [ absl-py tensorflow ];
 
   meta = with lib; {
