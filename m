From: "Joel Moberg" <joel.moberg@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] graph-tool: 2.2.42 -> 2.12
Date: Wed, 27 Jan 2016 16:04:43 +0000
Message-ID: <12647.patch.3918b73741af@nixpkgs.nixlore.dev>
In-Reply-To: <12647@nixpkgs.nixlore.dev>
References: <12647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12647/commits/3918b73741afde5420201c8cff84284f7502a150
X-GitHub-Login: joelmo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/graph-tool/2.x.x.nix | 12 +++++++-----
 1 file changed, 7 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/graph-tool/2.x.x.nix b/pkgs/development/python-modules/graph-tool/2.x.x.nix
index 46571978a6d3..445a4313990c 100644
--- a/pkgs/development/python-modules/graph-tool/2.x.x.nix
+++ b/pkgs/development/python-modules/graph-tool/2.x.x.nix
@@ -1,9 +1,9 @@
 { stdenv, fetchurl, python, cairomm, sparsehash, pycairo, automake, m4,
 pkgconfig, boost, expat, scipy, numpy, cgal, gmp, mpfr, lndir, makeWrapper,
-gobjectIntrospection, pygobject3, gtk3, matplotlib }:
+gobjectIntrospection, pygobject3, gtk3, matplotlib, autoconf, libtool }:
 
 stdenv.mkDerivation rec {
-  version = "2.2.42";
+  version = "2.12";
   name = "${python.libPrefix}-graph-tool-${version}";
 
   meta = with stdenv.lib; {
@@ -15,15 +15,17 @@ stdenv.mkDerivation rec {
   };
 
   src = fetchurl {
-    url = "http://downloads.skewed.de/graph-tool/graph-tool-${version}.tar.bz2";
-    sha256 = "124qmd0mgam7hm87gscp3836ymhhwwnlfm2c5pzpml06da1w0xg9";
+    url = "https://github.com/count0/graph-tool/archive/release-${version}.tar.gz";
+    sha256 = "12w58djyx6nn00wixqnxnxby9ksabhzdkkvynl8b89parfvfbpwl";
   };
 
   preConfigure = ''
+    patchShebangs autogen.sh
+    ./autogen.sh
     configureFlags="--with-python-module-path=$out/${python.sitePackages} --enable-openmp"
   '';
 
-  buildInputs = [ automake m4 pkgconfig makeWrapper ];
+  buildInputs = [ automake m4 pkgconfig makeWrapper autoconf libtool ];
 
   propagatedBuildInputs = [
     boost
