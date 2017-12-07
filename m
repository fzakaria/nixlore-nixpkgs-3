From: "Alain Lehmann" <alain.lehmann@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 044/100] graph-tool: use buildPythonPackage with format = "other";
Date: Thu, 07 Dec 2017 16:42:29 +0000
Message-ID: <32416.patch.97aa2f367dd7@nixpkgs.nixlore.dev>
In-Reply-To: <32416@nixpkgs.nixlore.dev>
References: <32416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32416/commits/97aa2f367dd72f57889e41ebdf7a9faccb954337
X-GitHub-Login: 1pakch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 83dc28cae2982f6aaa507192a19aff3ef0ff2074)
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
