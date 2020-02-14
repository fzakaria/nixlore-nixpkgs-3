From: "Marcus Boyd" <mwb@geosol.com.au>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/11] correctly bump python-jsonrpc-server 0.2.0 -> 0.3.4
Date: Fri, 14 Feb 2020 03:17:24 +0000
Message-ID: <80084.patch.c8feead79aae@nixpkgs.nixlore.dev>
In-Reply-To: <80084@nixpkgs.nixlore.dev>
References: <80084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80084/commits/c8feead79aae496aa0083101dc3de8f4c9dbeb12
X-GitHub-Login: marcus7070
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/python-jsonrpc-server/default.nix         | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/python-jsonrpc-server/default.nix b/pkgs/development/python-modules/python-jsonrpc-server/default.nix
index 1957faaf38b5..f6639b375023 100644
--- a/pkgs/development/python-modules/python-jsonrpc-server/default.nix
+++ b/pkgs/development/python-modules/python-jsonrpc-server/default.nix
@@ -1,6 +1,6 @@
 { stdenv, buildPythonPackage, fetchFromGitHub, pythonOlder
 , pytest, mock, pytestcov, coverage
-, future, futures
+, future, futures, ujson
 }:
 
 buildPythonPackage rec {
@@ -26,7 +26,8 @@ buildPythonPackage rec {
     pytest
   '';
 
-  propagatedBuildInputs = [ future ]
+  propagatedBuildInputs = [ ujson ]
+    ++ stdenv.lib.optional (pythonOlder "3.0") future
     ++ stdenv.lib.optional (pythonOlder "3.2") futures;
 
   meta = with stdenv.lib; {
