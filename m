From: "Ben Gamari" <ben@smart-cactus.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 051/100] swig: Use autoreconfHook
Date: Sat, 28 Oct 2017 00:07:06 +0000
Message-ID: <30882.patch.e7803a7a726a@nixpkgs.nixlore.dev>
In-Reply-To: <30882@nixpkgs.nixlore.dev>
References: <30882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30882/commits/e7803a7a726ad92dfc2b7cdd14b9e016c606f935
X-GitHub-Login: bgamari
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/misc/swig/2.x.nix | 8 +++-----
 pkgs/development/tools/misc/swig/3.x.nix | 8 +++-----
 2 files changed, 6 insertions(+), 10 deletions(-)

diff --git a/pkgs/development/tools/misc/swig/2.x.nix b/pkgs/development/tools/misc/swig/2.x.nix
index 6dbaca26c818..cf7573de45bc 100644
--- a/pkgs/development/tools/misc/swig/2.x.nix
+++ b/pkgs/development/tools/misc/swig/2.x.nix
@@ -1,4 +1,4 @@
-{ lib, stdenv, fetchFromGitHub, autoconf, automake, libtool, bison, pcre }:
+{ lib, stdenv, fetchFromGitHub, autoreconfHook, bison, pcre }:
 
 stdenv.mkDerivation rec {
   name = "swig-${version}";
@@ -11,7 +11,7 @@ stdenv.mkDerivation rec {
     sha256 = "0khm9gh5pczfcihr0pbicaicc4v9kjm5ip2alvkhmbb3ga6njkcm";
   };
 
-  nativeBuildInputs = [ autoconf automake libtool bison ];
+  nativeBuildInputs = [ autoreconfHook bison ];
   buildInputs = [ pcre ];
 
   configureFlags = "--without-tcl";
@@ -21,9 +21,7 @@ stdenv.mkDerivation rec {
     sed -i '/man1/d' CCache/Makefile.in
   '';
 
-  preConfigure = ''
-    ./autogen.sh
-  '';
+  autoreconfPhase = '' ./autogen.sh '';
 
   meta = {
     description = "SWIG, an interface compiler that connects C/C++ code to higher-level languages";
diff --git a/pkgs/development/tools/misc/swig/3.x.nix b/pkgs/development/tools/misc/swig/3.x.nix
index 9b4fd05dc0a0..a32a3bacae81 100644
--- a/pkgs/development/tools/misc/swig/3.x.nix
+++ b/pkgs/development/tools/misc/swig/3.x.nix
@@ -1,4 +1,4 @@
-{ lib, stdenv, fetchFromGitHub, autoconf, automake, libtool, bison, pcre }:
+{ lib, stdenv, fetchFromGitHub, autoreconfHook, bison, pcre }:
 
 stdenv.mkDerivation rec {
   name = "swig-${version}";
@@ -11,7 +11,7 @@ stdenv.mkDerivation rec {
     sha256 = "1wyffskbkzj5zyhjnnpip80xzsjcr3p0q5486z3wdwabnysnhn8n";
   };
 
-  nativeBuildInputs = [ autoconf automake libtool bison ];
+  nativeBuildInputs = [ autoreconfHook bison ];
   buildInputs = [ pcre ];
 
   configureFlags = "--without-tcl";
@@ -21,9 +21,7 @@ stdenv.mkDerivation rec {
     sed -i '/man1/d' CCache/Makefile.in
   '';
 
-  preConfigure = ''
-    ./autogen.sh
-  '';
+  autoreconfPhase = '' ./autogen.sh '';
 
   meta = with stdenv.lib; {
     description = "SWIG, an interface compiler that connects C/C++ code to higher-level languages";
