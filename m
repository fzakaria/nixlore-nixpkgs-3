From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] intelhex: enable tests
Date: Wed, 14 Jun 2017 21:36:11 +0000
Message-ID: <26581.patch.20acfd589937@nixpkgs.nixlore.dev>
In-Reply-To: <26581@nixpkgs.nixlore.dev>
References: <26581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26581/commits/20acfd589937d064807c1d50cf81df6b8c8ecf89
X-GitHub-Login: pjones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(they seem to work for all somehow)
---
 pkgs/development/python-modules/intelhex/default.nix | 7 -------
 1 file changed, 7 deletions(-)

diff --git a/pkgs/development/python-modules/intelhex/default.nix b/pkgs/development/python-modules/intelhex/default.nix
index 47fc5c265fbd..1eb04b9999a8 100644
--- a/pkgs/development/python-modules/intelhex/default.nix
+++ b/pkgs/development/python-modules/intelhex/default.nix
@@ -13,13 +13,6 @@ buildPythonPackage rec {
     sha256 = "0k5l1mn3gv1vb0jd24ygxksx8xqr57y1ivgyj37jsrwpzrp167kw";
   };
 
-  # FAIL: test_xrange_longint (intelhex.test.TestXrangeLongInt)
-  # AssertionError: OverflowError not raised
-  #
-  # Harmless test failure:
-  #  https://github.com/bialix/intelhex/issues/14
-  doCheck = false;
-
   meta = {
     homepage = https://github.com/bialix/intelhex;
     description = "Python library for Intel HEX files manipulations";
