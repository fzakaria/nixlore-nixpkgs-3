From: "Nick Spinale" <nick@nickspinale.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] plyplus: enable for python3
Date: Wed, 11 Sep 2019 23:06:59 +0000
Message-ID: <68527.patch.982b85b578ee@nixpkgs.nixlore.dev>
In-Reply-To: <68527@nixpkgs.nixlore.dev>
References: <68527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68527/commits/982b85b578ee58f1b157cca42ee5a7ba7a160796
X-GitHub-Login: nspin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/plyplus/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/plyplus/default.nix b/pkgs/development/python-modules/plyplus/default.nix
index 2b18d114f3f6..41327c6fc486 100644
--- a/pkgs/development/python-modules/plyplus/default.nix
+++ b/pkgs/development/python-modules/plyplus/default.nix
@@ -10,7 +10,7 @@ buildPythonPackage rec {
 
   propagatedBuildInputs = [ ply ];
 
-  disabled = isPy3k;
+  doCheck = !isPy3k;
 
   meta = {
     homepage = https://github.com/erezsh/plyplus;
