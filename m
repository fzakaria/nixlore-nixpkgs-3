From: =?utf-8?q?Robert_Sch=C3=BCtz?= <robert.schuetz@stud.uni-heidelberg.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 077/100] pythonPackages.CommonMark: move expression
Date: Sun, 08 Apr 2018 01:05:23 +0000
Message-ID: <38586.patch.f11e0d31c88c@nixpkgs.nixlore.dev>
In-Reply-To: <38586@nixpkgs.nixlore.dev>
References: <38586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38586/commits/f11e0d31c88c35fd7272e992b700a3f56d83cbdf
X-GitHub-Login: baroncharlus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit b549f18b6c10d256a40979af16060b00427efd1b)
---
 .../python-modules/commonmark/default.nix         | 15 ++++++---------
 1 file changed, 6 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/python-modules/commonmark/default.nix b/pkgs/development/python-modules/commonmark/default.nix
index d6cd69f6c8ae..dcc741f87350 100644
--- a/pkgs/development/python-modules/commonmark/default.nix
+++ b/pkgs/development/python-modules/commonmark/default.nix
@@ -1,22 +1,19 @@
-{ lib, buildPythonPackage, fetchPypi, isPy3k, glibcLocales, future }:
+{ lib, buildPythonPackage, fetchPypi, flake8, glibcLocales, future }:
 
 buildPythonPackage rec {
   pname = "CommonMark";
-  version = "0.7.5";
+  version = "0.6.3";
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "4dfbbd1dbc669a9b71a015032b2bbe5c4b019ca8b6ca410d89cf7020de46d2c0";
+    sha256 = "ee5a88f23678794592efe3fc11033f17fc77b3296a85f5e1d5b715f8e110a773";
   };
 
-  preCheck = ''
-    export LC_ALL="en_US.UTF-8"
-  '';
+  LC_ALL="en_US.UTF-8";
 
-  # UnicodeEncodeError on Python 2
-  doCheck = isPy3k;
+  doCheck = false;
 
-  checkInputs = [  glibcLocales ];
+  buildInputs = [ flake8 glibcLocales ];
   propagatedBuildInputs = [ future ];
 
   meta = with lib; {
