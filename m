From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] pytaglib: fix tests
Date: Wed, 25 Apr 2018 18:17:30 +0000
Message-ID: <39498.patch.c03400d2a2fc@nixpkgs.nixlore.dev>
In-Reply-To: <39498@nixpkgs.nixlore.dev>
References: <39498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39498/commits/c03400d2a2fc791558b1367ef806f2963d7b3740
X-GitHub-Login: mrkkrp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pytaglib/default.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/development/python-modules/pytaglib/default.nix b/pkgs/development/python-modules/pytaglib/default.nix
index 2be2a9710f6b..9af24ae7ce3b 100644
--- a/pkgs/development/python-modules/pytaglib/default.nix
+++ b/pkgs/development/python-modules/pytaglib/default.nix
@@ -3,6 +3,8 @@
 , fetchPypi
 , taglib
 , cython
+, pytest
+, glibcLocales
 }:
 
 buildPythonPackage rec {
@@ -16,6 +18,12 @@ buildPythonPackage rec {
 
   buildInputs = [ taglib cython ];
 
+  checkInputs = [ pytest glibcLocales ];
+
+  checkPhase = ''
+    LC_ALL=en_US.utf-8 pytest .
+  '';
+
   meta = {
     homepage = https://github.com/supermihi/pytaglib;
     description = "Python 2.x/3.x bindings for the Taglib audio metadata library";
