From: =?utf-8?q?Robert_Sch=C3=BCtz?= <robert.schuetz@stud.uni-heidelberg.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] Revert "pythonPackages.wptserve: fix build by adding a local h2 3.0.1 instance"
Date: Sun, 03 Mar 2019 01:44:56 +0000
Message-ID: <56743.patch.a2c2f894d6cc@nixpkgs.nixlore.dev>
In-Reply-To: <56743@nixpkgs.nixlore.dev>
References: <56743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56743/commits/a2c2f894d6cc541bced4819923e7c9f8067fe589
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 3e603b18a5f7f77f965b4f8532df234aa9f187a6.
Python packages' dependencies should not be overridden because
having multiple versions in $PYTHONPATH breaks stuff.
---
 .../development/python-modules/wptserve/default.nix | 13 -------------
 1 file changed, 13 deletions(-)

diff --git a/pkgs/development/python-modules/wptserve/default.nix b/pkgs/development/python-modules/wptserve/default.nix
index 51dc3d767b33..7258ec30f9f5 100644
--- a/pkgs/development/python-modules/wptserve/default.nix
+++ b/pkgs/development/python-modules/wptserve/default.nix
@@ -5,19 +5,6 @@
 , isPy3k
 }:
 
-let
-  _h2 = h2;
-in let
-  h2 = _h2.overrideAttrs (x: {
-    version = "3.0.1";
-    src = fetchPypi {
-      pname = "h2";
-      version = "3.0.1";
-      sha256 = "0r3f43r0v7sqgdjjg5ngw0dndk2v6cyd0jncpwya54m37y42z5mj";
-    };
-  });
-in
-
 buildPythonPackage rec {
   pname = "wptserve";
   version = "2.0";
