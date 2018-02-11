From: "Alain Lehmann" <alain.lehmann@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] graph-tool: use buildPythonPackage with format = "other";
Date: Sun, 11 Feb 2018 23:52:25 +0000
Message-ID: <34864.patch.83dc28cae298@nixpkgs.nixlore.dev>
In-Reply-To: <34864@nixpkgs.nixlore.dev>
References: <34864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34864/commits/83dc28cae2982f6aaa507192a19aff3ef0ff2074
X-GitHub-Login: ciderale
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/graph-tool/2.x.x.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/graph-tool/2.x.x.nix b/pkgs/development/python-modules/graph-tool/2.x.x.nix
index b3ed1a8b6ec8..0b89303dd5ab 100644
--- a/pkgs/development/python-modules/graph-tool/2.x.x.nix
+++ b/pkgs/development/python-modules/graph-tool/2.x.x.nix
@@ -1,13 +1,13 @@
 { stdenv, fetchurl, python, cairomm, sparsehash, pycairo, autoreconfHook,
 pkgconfig, boost, expat, scipy, numpy, cgal, gmp, mpfr, lndir,
-gobjectIntrospection, pygobject3, gtk3, matplotlib, ncurses }:
+gobjectIntrospection, pygobject3, gtk3, matplotlib, ncurses,
+buildPythonPackage }:
 
-stdenv.mkDerivation rec {
+buildPythonPackage rec {
+  format = "other";
   version = "2.26";
   name = "${python.libPrefix}-graph-tool-${version}";
 
-  pythonModule = python;
-
   meta = with stdenv.lib; {
     description = "Python module for manipulation and statistical analysis of graphs";
     homepage    = http://graph-tool.skewed.de/;
