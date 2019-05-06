From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.flask-pymongo: normalize pname
Date: Mon, 06 May 2019 00:22:11 +0000
Message-ID: <61024.patch.8b9e8cb1c0e5@nixpkgs.nixlore.dev>
In-Reply-To: <61024@nixpkgs.nixlore.dev>
References: <61024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61024/commits/8b9e8cb1c0e5f50367f106f5c3f40174c14979d8
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/Flask-PyMongo/default.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/Flask-PyMongo/default.nix b/pkgs/development/python-modules/Flask-PyMongo/default.nix
index 12212b607865..3a01c9ba9831 100644
--- a/pkgs/development/python-modules/Flask-PyMongo/default.nix
+++ b/pkgs/development/python-modules/Flask-PyMongo/default.nix
@@ -8,18 +8,19 @@
 }:
 
 buildPythonPackage rec {
-  pname = "Flask-PyMongo";
+  pname = "flask-pymongo";
   version = "2.3.0";
 
   src = fetchPypi {
-    inherit pname version;
+    pname = "Flask-PyMongo";
+    inherit version;
     sha256 = "051kwdk07y4xm4yawcjhn6bz8swxp9nanv7jj35mz2l0r0nv03k2";
   };
 
   checkInputs = [ pytest ];
 
   checkPhase = ''
-    py.test
+    pytest
   '';
 
   # Tests seem to hang
