From: =?utf-8?q?Domen_Ko=C5=BEar?= <domen@dev.si>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] flake8: 2.4.1 -> 2.5.0
Date: Thu, 15 Oct 2015 13:04:19 +0000
Message-ID: <10399.patch.f61f0768bc9e@nixpkgs.nixlore.dev>
In-Reply-To: <10399@nixpkgs.nixlore.dev>
References: <10399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10399/commits/f61f0768bc9eb2bc62a24a3f52a3d62c6b4762e9
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 11 ++---------
 1 file changed, 2 insertions(+), 9 deletions(-)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 8d6432dd136e..a1fdfd9eb641 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -6391,23 +6391,16 @@ let
   };
 
   flake8 = buildPythonPackage (rec {
-    name = "flake8-2.4.1";
+    name = "flake8-2.5.0";
 
     src = pkgs.fetchurl {
       url = "http://pypi.python.org/packages/source/f/flake8/${name}.tar.gz";
-      sha256 = "0dvmrpv7x98xkzffjz1z7lqr90sp5zdz16bdwckfd1cckpjvnzif";
+      sha256 = "137qwipa4z6z8z7n0zg7kg6qi3348l8ck6zqa4yyjah9xv3ch5l2";
     };
 
     buildInputs = with self; [ nose mock ];
     propagatedBuildInputs = with self; [ pyflakes pep8 mccabe ];
 
-    # tests fail due to outdated mock
-    doCheck = false;
-    # requires old pyflakes for no reason
-    preBuild = ''
-      sed -i 's/.*"pyflakes.*/   "pyflakes",/' setup.py
-    '';
-
     meta = {
       description = "Code checking using pep8 and pyflakes";
       homepage = http://pypi.python.org/pypi/flake8;
