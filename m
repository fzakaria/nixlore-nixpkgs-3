From: "Patrick Mahoney" <pat@polycrystal.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] s6: update to 2.0.1.0
Date: Thu, 15 Jan 2015 22:28:43 +0000
Message-ID: <5795.patch.50c746f98386@nixpkgs.nixlore.dev>
In-Reply-To: <5795@nixpkgs.nixlore.dev>
References: <5795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5795/commits/50c746f983866559090068c039a0e74ed9c4c4af
X-GitHub-Login: pmahoney
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/s6/default.nix | 13 ++++++++-----
 1 file changed, 8 insertions(+), 5 deletions(-)

diff --git a/pkgs/servers/s6/default.nix b/pkgs/servers/s6/default.nix
index 32d219bf4aaf..1452f82573e9 100644
--- a/pkgs/servers/s6/default.nix
+++ b/pkgs/servers/s6/default.nix
@@ -1,20 +1,23 @@
-{ stdenv, execline, fetchurl, skalibs }:
+{ stdenv, execline, fetchgit, skalibs }:
 
 let
 
-  version = "2.0.0.0";
+  version = "2.0.1.0";
 
 in stdenv.mkDerivation rec {
 
   name = "s6-${version}";
 
-  src = fetchurl {
-    url = "http://www.skarnet.org/software/s6/${name}.tar.gz";
-    sha256 = "14x4l3xp152c9v34zs7nzxzacizfpp0k0lzwh40rxm0w5wz4x0ls";
+  src = fetchgit {
+    url = "git://git.skarnet.org/s6";
+    rev = "refs/tags/v${version}";
+    sha256 = "1x7za0b1a2i6xn06grpb5j361s9bl4524bp5mz3zcdg8s9nil50d";
   };
 
   dontDisableStatic = true;
 
+  enableParallelBuilding = true;
+
   configureFlags = [
     "--with-sysdeps=${skalibs}/lib/skalibs/sysdeps"
     "--with-include=${skalibs}/include"
