From: "Sebastien Bourdeauducq" <sb@m-labs.hk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python: svgwrite: disable on Python 3.8
Date: Wed, 22 Apr 2020 11:31:16 +0000
Message-ID: <85763.patch.9f842a5c4c2f@nixpkgs.nixlore.dev>
In-Reply-To: <85763@nixpkgs.nixlore.dev>
References: <85763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85763/commits/9f842a5c4c2f822ab898c6923e0068ecab982aa4
X-GitHub-Login: sbourdeauducq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/svgwrite/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/svgwrite/default.nix b/pkgs/development/python-modules/svgwrite/default.nix
index b0424100e6a5..6cf234b4ab45 100644
--- a/pkgs/development/python-modules/svgwrite/default.nix
+++ b/pkgs/development/python-modules/svgwrite/default.nix
@@ -1,5 +1,6 @@
 { lib
 , buildPythonPackage
+, pythonAtLeast
 , fetchFromGitHub
 , pyparsing
 , pytest
@@ -8,6 +9,7 @@
 buildPythonPackage rec {
   pname = "svgwrite";
   version = "1.3.1";
+  disabled = pythonAtLeast "3.8";
 
   src = fetchFromGitHub {
     owner = "mozman";
@@ -33,7 +35,6 @@ buildPythonPackage rec {
     description = "A Python library to create SVG drawings";
     homepage = https://github.com/mozman/svgwrite;
     license = licenses.mit;
-    broken = true;
   };
 
 }
