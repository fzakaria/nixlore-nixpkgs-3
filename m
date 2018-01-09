From: "Felix Breidenstein" <mail@felixbreidenstein.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] vincenty: Correct 'pythonApplication' to 'pythonPackage'
Date: Tue, 09 Jan 2018 22:31:23 +0000
Message-ID: <33675.patch.6d270c589246@nixpkgs.nixlore.dev>
In-Reply-To: <33675@nixpkgs.nixlore.dev>
References: <33675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33675/commits/6d270c58924676cbd5dc0df9fe32851c36b47372
X-GitHub-Login: fleaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/vincenty/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/vincenty/default.nix b/pkgs/development/python-modules/vincenty/default.nix
index 0d10dbb97735..f9ef4e303427 100644
--- a/pkgs/development/python-modules/vincenty/default.nix
+++ b/pkgs/development/python-modules/vincenty/default.nix
@@ -1,6 +1,6 @@
-{ stdenv, fetchPypi, buildPythonApplication }:
+{ stdenv, fetchPypi, buildPythonPackage }:
 
-buildPythonApplication rec {
+buildPythonPackage rec {
   name = "${pname}-${version}";
   version = "0.1.4";
   pname = "vincenty";
