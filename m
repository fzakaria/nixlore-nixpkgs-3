From: "rnhmjoj" <rnhmjoj@inventati.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python.pkgs.plone-testing: fix build
Date: Mon, 07 Jan 2019 10:58:25 +0000
Message-ID: <53557.patch.994dc146853b@nixpkgs.nixlore.dev>
In-Reply-To: <53557@nixpkgs.nixlore.dev>
References: <53557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53557/commits/994dc146853b2970277a9863e22b5a6b009131ef
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit bb9edd458e041fafdcc8da6f5bf709bc7c755911)
---
 pkgs/development/python-modules/plone-testing/default.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/plone-testing/default.nix b/pkgs/development/python-modules/plone-testing/default.nix
index 6f18a74f0738..81203c2e438f 100644
--- a/pkgs/development/python-modules/plone-testing/default.nix
+++ b/pkgs/development/python-modules/plone-testing/default.nix
@@ -1,6 +1,7 @@
 { lib
 , buildPythonPackage
 , fetchPypi
+, six
 , zope_testing
 , setuptools
 }:
@@ -14,7 +15,7 @@ buildPythonPackage rec {
     sha256 = "8aa7c45237b883ea1d1c28fb465322f69310b084b9f9b6a79af64401b649dc4c";
   };
 
-  propagatedBuildInputs = [ setuptools zope_testing ];
+  propagatedBuildInputs = [ six setuptools zope_testing ];
 
   # Huge amount of testing dependencies (including Zope2)
   doCheck = false;
@@ -24,4 +25,4 @@ buildPythonPackage rec {
     homepage = https://github.com/plone/plone.testing;
     license = lib.licenses.bsd3;
   };
-}
\ No newline at end of file
+}
