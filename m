From: =?utf-8?q?Vladim=C3=ADr_=C4=8Cun=C3=A1t?= <vcunat@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 032/100] gd: use 2.0.* from Debian to fix security
Date: Tue, 30 Aug 2016 03:03:16 +0000
Message-ID: <18105.patch.f06e94b8b8b7@nixpkgs.nixlore.dev>
In-Reply-To: <18105@nixpkgs.nixlore.dev>
References: <18105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18105/commits/f06e94b8b8b7125baec6eaffc4bea8c29f257a7e
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/gd/default.nix | 21 ++++++++++++++-------
 1 file changed, 14 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/libraries/gd/default.nix b/pkgs/development/libraries/gd/default.nix
index 7c3c53626b5d..5dd62124f08c 100644
--- a/pkgs/development/libraries/gd/default.nix
+++ b/pkgs/development/libraries/gd/default.nix
@@ -1,13 +1,20 @@
-{stdenv, fetchurl, zlib, libpng, freetype, libjpeg, fontconfig}:
+{stdenv, fetchgit, zlib, libpng, freetype, libjpeg, fontconfig}:
 
 stdenv.mkDerivation {
-  name = "gd-2.0.35";
-  
-  src = fetchurl {
-    url = http://www.libgd.org/releases/gd-2.0.35.tar.bz2;
-    sha256 = "1y80lcmb8qbzf0a28841zxhq9ndfapmh2fsrqfd9lalxfj8288mz";
+  name = "gd-2.0.36pre";
+
+  src = fetchgit {
+    url = git://anonscm.debian.org/collab-maint/libgd2.git;
+    rev = "787b93feeea519d7cac40d59a264280e31c0b01c"; # master-wheezy "now"
+    sha256 = "003wm1av6l8bmcrl7w5bs1az1mw325bp5a8hxdq99l0ypw0f3xd2";
   };
-  
+  prePatch = ''
+    for p in $(cat debian/patches/series); do
+      echo "Applying '$p':"
+      patch -p1 < "debian/patches/$p"
+    done
+  '';
+
   buildInputs = [zlib libpng freetype];
 
   propagatedBuildInputs = [libjpeg fontconfig]; # urgh
