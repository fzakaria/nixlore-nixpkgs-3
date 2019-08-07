From: "Luis Pedro Coelho" <luis@luispedro.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pythonPackages.jug: 1.6.8 -> 1.6.9
Date: Wed, 07 Aug 2019 09:54:21 +0000
Message-ID: <66261.patch.034a97ecc1aa@nixpkgs.nixlore.dev>
In-Reply-To: <66261@nixpkgs.nixlore.dev>
References: <66261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66261/commits/034a97ecc1aaa7f75829253c42d14dd13be9cb2f
X-GitHub-Login: luispedro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Removes the need to patch the code for NumPy 1.17.0
---
 pkgs/development/python-modules/jug/default.nix | 13 ++-----------
 1 file changed, 2 insertions(+), 11 deletions(-)

diff --git a/pkgs/development/python-modules/jug/default.nix b/pkgs/development/python-modules/jug/default.nix
index cb6aa142db05..ad26b62931d8 100644
--- a/pkgs/development/python-modules/jug/default.nix
+++ b/pkgs/development/python-modules/jug/default.nix
@@ -5,7 +5,7 @@
 
 buildPythonPackage rec {
   pname = "Jug";
-  version = "1.6.8";
+  version = "1.6.9";
   buildInputs = [ nose numpy ];
   propagatedBuildInputs = [
     bottle
@@ -16,18 +16,9 @@ buildPythonPackage rec {
     zlib
   ];
 
-  patches = [
-    # Fix numpy usage. Remove with the next release
-    (fetchpatch {
-      url = "https://github.com/luispedro/jug/commit/814405ce1553d3d2e2e96cfbeae05d63dc4f2491.patch";
-      sha256 = "1l8sssp856dmhxbnv3pzxgwgpv6rb884l0in5x7q19czwn5a4vmv";
-      excludes = [ "ChangeLog" ];
-    })
-  ];
-
   src = fetchPypi {
     inherit pname version;
-    sha256 = "0s1l1ln9s6mi2aa132gqr789nnhdpiw057j3sp54v1sbq2cwd42p";
+    sha256 = "0193hp8ap6caw57jdch3vw0hl5m8942lxhjdsfaxk4bfb239l5kz";
   };
 
   meta = with stdenv.lib; {
