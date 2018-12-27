From: "agracie" <agracie@linode.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mkl: fix hash on Darwin
Date: Thu, 27 Dec 2018 01:59:28 +0000
Message-ID: <52950.patch.a3fc481b76e2@nixpkgs.nixlore.dev>
In-Reply-To: <52950@nixpkgs.nixlore.dev>
References: <52950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52950/commits/a3fc481b76e29f9c49465d606bcaa2d385fd729a
X-GitHub-Login: agracie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/science/math/mkl/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/science/math/mkl/default.nix b/pkgs/development/libraries/science/math/mkl/default.nix
index 0eecb2012f1e..0801238fb121 100644
--- a/pkgs/development/libraries/science/math/mkl/default.nix
+++ b/pkgs/development/libraries/science/math/mkl/default.nix
@@ -60,7 +60,7 @@ stdenvNoCC.mkDerivation rec {
   outputHashAlgo = "sha256";
   outputHashMode = "recursive";
   outputHash = if stdenvNoCC.isDarwin
-    then "0000000000000000000000000000000000000000000000000000"
+    then "00d49ls9vcjan1ngq2wx2q4p6lnm05zwh67hsmj7bnq43ykrfibw"
     else "1amagcaan0hk3x9v7gg03gkw02n066v4kmjb32yyzsy5rfrivb1a";
 
   meta = with stdenvNoCC.lib; {
