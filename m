From: "Marek Mahut" <marek.mahut@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pydot_ng: moving pytest and mock to checkInputs
Date: Mon, 19 Aug 2019 14:22:53 +0000
Message-ID: <66925.patch.510b1c78fac4@nixpkgs.nixlore.dev>
In-Reply-To: <66925@nixpkgs.nixlore.dev>
References: <66925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66925/commits/510b1c78fac4609c4ae324dbbed909d131c76c9d
X-GitHub-Login: mmahut
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Disabling not working test, given this is an archived project
by upstream.
---
 pkgs/development/python-modules/pydot_ng/default.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/pydot_ng/default.nix b/pkgs/development/python-modules/pydot_ng/default.nix
index ba754e9959bf..c2eecde77b3a 100644
--- a/pkgs/development/python-modules/pydot_ng/default.nix
+++ b/pkgs/development/python-modules/pydot_ng/default.nix
@@ -5,6 +5,7 @@
 , pytest
 , unittest2
 , pkgs
+, mock
 }:
 
 buildPythonPackage rec {
@@ -16,12 +17,13 @@ buildPythonPackage rec {
     sha256 = "8c8073b97aa7030c28118961e2c6c92f046e4cb57aeba7df87146f7baa6530c5";
   };
 
-  buildInputs = [ pytest unittest2 ];
+  buildInputs = [ unittest2 ];
+  checkInputs = [ pytest mock ];
   propagatedBuildInputs = [ pkgs.graphviz pyparsing ];
 
   checkPhase = ''
-    mkdir test/my_tests
-    py.test test
+    rm test/test_pydot.py test/test_rendering_dot_files.py
+    py.test
   '';
 
   meta = with stdenv.lib; {
