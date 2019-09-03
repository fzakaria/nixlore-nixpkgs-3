From: "Will Dietz" <w@wdtz.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] recode: use pre-generated tarball to avoid gen, fix
Date: Tue, 03 Sep 2019 23:48:04 +0000
Message-ID: <68045.patch.178dd5255749@nixpkgs.nixlore.dev>
In-Reply-To: <68045@nixpkgs.nixlore.dev>
References: <68045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68045/commits/178dd5255749b0729cc90179f569a3967344f504
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/text/recode/default.nix | 21 +++++++--------------
 1 file changed, 7 insertions(+), 14 deletions(-)

diff --git a/pkgs/tools/text/recode/default.nix b/pkgs/tools/text/recode/default.nix
index 90082e04b0c9..fd98d2642706 100644
--- a/pkgs/tools/text/recode/default.nix
+++ b/pkgs/tools/text/recode/default.nix
@@ -1,26 +1,19 @@
-{ stdenv, fetchFromGitHub, python, perl, intltool, flex, autoreconfHook
-, texinfo, libiconv, libintl }:
+{ stdenv, fetchurl, python, perl, intltool, flex, texinfo, libiconv, libintl }:
 
 stdenv.mkDerivation rec {
   pname = "recode";
   version = "3.7.2";
 
-  src = fetchFromGitHub {
-    owner = "rrthomas";
-    repo = pname;
-    rev = "v${version}";
-    sha256 = "06xdln5lc7ba7s7x911zbyncg8dp1ybn5pxzmkr95hf1bid23rdq";
-    fetchSubmodules = true;
+  # Use official tarball, avoid need to bootstrap/generate build system
+  src = fetchurl {
+    url = "https://github.com/rrthomas/${pname}/releases/download/v${version}/${pname}-${version}.tar.gz";
+    sha256 = "1k1rjbcna6xn0nq8na9wi1d54q5671gc4s1ibkgayx95l47rsb4b";
   };
 
-  nativeBuildInputs = [ python perl intltool flex texinfo autoreconfHook libiconv ];
+  nativeBuildInputs = [ python python.pkgs.cython perl intltool flex texinfo libiconv ];
   buildInputs = [ libintl ];
 
-  #doCheck = false; # fails 10 out of 16 tests
-
-  #preCheck = ''
-  #  checkFlagsArray=(CPPFLAGS="-I../lib" LDFLAGS="-L../src/.libs -Wl,-rpath=../src/.libs")
-  #'';
+  doCheck = true;
 
   meta = {
     homepage = https://github.com/rrthomas/recode;
