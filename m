From: "Martin Lavoie" <broemartino@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fedpkg: fix build
Date: Fri, 20 Sep 2019 01:15:12 +0000
Message-ID: <69128.patch.1ee3d8f3f537@nixpkgs.nixlore.dev>
In-Reply-To: <69128@nixpkgs.nixlore.dev>
References: <69128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69128/commits/1ee3d8f3f53773ec87352d3c9f04a1999e8810d4
X-GitHub-Login: refnil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/fedpkg/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/tools/fedpkg/default.nix b/pkgs/development/tools/fedpkg/default.nix
index 5548b20de83c..fb4bf988b993 100644
--- a/pkgs/development/tools/fedpkg/default.nix
+++ b/pkgs/development/tools/fedpkg/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, buildPythonApplication, buildPythonPackage, isPy3k, fetchurl, rpkg, offtrac, urlgrabber, pyopenssl, python_fedora }:
+{ stdenv, buildPythonApplication, buildPythonPackage, isPy3k, fetchurl, rpkg, offtrac, urlgrabber, pyopenssl, python_fedora, git }:
 
 let
   fedora_cert = buildPythonPackage rec {
@@ -25,6 +25,7 @@ in buildPythonApplication rec {
   };
   patches = [ ./fix-paths.patch ];
   propagatedBuildInputs = [ rpkg offtrac urlgrabber fedora_cert ];
+  checkInputs = [ git ];
 
   meta = with stdenv.lib; {
     description = "Subclass of the rpkg project for dealing with rpm packaging";
