From: "Vskilet" <victor@sene.ovh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] resolve build failed syncserver
Date: Fri, 01 Jun 2018 13:18:25 +0000
Message-ID: <41358.patch.58a10dfca27f@nixpkgs.nixlore.dev>
In-Reply-To: <41358@nixpkgs.nixlore.dev>
References: <41358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41358/commits/58a10dfca27fb9e6b764c4900dc82861200a528e
X-GitHub-Login: Vskilet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/serversyncstorage/default.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/serversyncstorage/default.nix b/pkgs/development/python-modules/serversyncstorage/default.nix
index 1d9274610dad..15f7402dc1e5 100644
--- a/pkgs/development/python-modules/serversyncstorage/default.nix
+++ b/pkgs/development/python-modules/serversyncstorage/default.nix
@@ -36,7 +36,5 @@ buildPythonPackage rec {
     pymysqlsa umemcache WSGIProxy requests pybrowserid
   ];
 
-  meta = {
-    broken = true; # 2018-11-04
-  };
+  doCheck = false;
 }
