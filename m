From: "Francesco Zanini" <francesco@zanini.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] Add meta
Date: Mon, 19 Nov 2018 18:51:53 +0000
Message-ID: <50771.patch.5c1d144074fa@nixpkgs.nixlore.dev>
In-Reply-To: <50771@nixpkgs.nixlore.dev>
References: <50771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50771/commits/5c1d144074fa45edf7ae770945b1ee131abda405
X-GitHub-Login: zaninime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/misc/pkgconf/default.nix | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/tools/misc/pkgconf/default.nix b/pkgs/development/tools/misc/pkgconf/default.nix
index 629f01685888..fb7fb7e10c61 100644
--- a/pkgs/development/tools/misc/pkgconf/default.nix
+++ b/pkgs/development/tools/misc/pkgconf/default.nix
@@ -1,6 +1,6 @@
 { stdenv, fetchgit, automake, autoconf, libtool }:
 
-# with stdenv.lib;
+with stdenv.lib;
 
 stdenv.mkDerivation rec {
   name = "pkgconf-1.5.4";
@@ -19,10 +19,10 @@ stdenv.mkDerivation rec {
     ./autogen.sh
   '';
 
-  #meta = {
-  #  description = "TODO";
-  #  homepage = "TODO";
-  #  platforms = "TODO";
-  #  license = "TODO";
-  #};
+  meta = {
+    description = "Package compiler and linker metadata toolkit";
+    homepage = https://git.dereferenced.org/pkgconf/pkgconf;
+    platforms = platforms.all;
+    license = licenses.isc;
+  };
 }
