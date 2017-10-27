From: =?utf-8?q?Ertugrul_S=C3=B6ylemez?= <erso@intelego.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python: ldap3 1.0.4 -> 2.2.4
Date: Fri, 27 Oct 2017 08:34:14 +0000
Message-ID: <30859.patch.207481ddca80@nixpkgs.nixlore.dev>
In-Reply-To: <30859@nixpkgs.nixlore.dev>
References: <30859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30859/commits/207481ddca8026cb8f3d77cdb1574efdfa97e67d
X-GitHub-Login: esoeylemez
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index cf670a40c6cc..da462d147a0f 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -17450,16 +17450,16 @@ in {
   };
 
   ldap3 = buildPythonPackage rec {
-    version = "1.0.4";
+    version = "2.2.4";
     name = "ldap3-${version}";
 
     src = pkgs.fetchurl {
       url = "mirror://pypi/l/ldap3/${name}.tar.gz";
-      sha256 = "0j4qqj9vq022hy7wfqn8s0j4vm2g6paabbzas1vbyspawvcfai98";
+      sha256 = "0116c2rmysf1l5035s6c9l4j43415dcxkqr95sx4dw70x1qddi20";
     };
 
     buildInputs = with self; [ gssapi ];
-
+    doCheck = pythonOlder "3.5";
     propagatedBuildInputs = with self; [ pyasn1 ];
 
     meta = {
