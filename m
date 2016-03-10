From: "zimbatm" <zimbatm@zimbatm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] man: fixes etc, default pager and stuff
Date: Thu, 10 Mar 2016 15:55:52 +0000
Message-ID: <13816.patch.08e4feaa048a@nixpkgs.nixlore.dev>
In-Reply-To: <13816@nixpkgs.nixlore.dev>
References: <13816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13816/commits/08e4feaa048a2c6884aa2d98da10ad77ba18fb7d
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This package still needs a bit of work to be decent.

For example there are default paths in the man_db.conf that probably
don't match to anything.

Also I don't know enough about man's lookup mechanism.

There is an unecessary sbin symlink folder.

The locales should be put in a separate i18n output.
---
 pkgs/tools/misc/man-db/default.nix | 19 ++++++-------------
 1 file changed, 6 insertions(+), 13 deletions(-)

diff --git a/pkgs/tools/misc/man-db/default.nix b/pkgs/tools/misc/man-db/default.nix
index d77b7ff48128..2e872358a64b 100644
--- a/pkgs/tools/misc/man-db/default.nix
+++ b/pkgs/tools/misc/man-db/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, fetchurl, pkgconfig, libpipeline, db, groff }:
+{ stdenv, fetchurl, pkgconfig, libpipeline, db, groff, less }:
  
 stdenv.mkDerivation rec {
   name = "man-db-2.7.5";
@@ -8,11 +8,12 @@ stdenv.mkDerivation rec {
     sha256 = "056a3il7agfazac12yggcg4gf412yq34k065im0cpfxbcw6xskaw";
   };
   
-  buildInputs = [ pkgconfig libpipeline db groff ];
+  nativeBuildInputs = [ pkgconfig ];
+  buildInputs = [ libpipeline db groff less ];
 
   configureFlags = [
     "--disable-setuid"
-    "--sysconfdir=/etc"
+    "--sysconfdir=\${out}/etc"
     "--localstatedir=/var"
     "--with-systemdtmpfilesdir=\${out}/lib/tmpfiles.d"
     "--with-eqn=${groff}/bin/eqn"
@@ -23,18 +24,10 @@ stdenv.mkDerivation rec {
     "--with-tbl=${groff}/bin/tbl"
   ];
 
-  installFlags = [ "DESTDIR=\${out}" ];
-
-  postInstall = ''
-    mv $out/$out/* $out
-    DIR=$out/$out
-    while rmdir $DIR 2>/dev/null; do
-      DIR="$(dirname "$DIR")"
-    done
-  '';
+  installFlags = [ "PREFIX=\${out}" ];
 
   meta = with stdenv.lib; {
-    homepage = "http://man-db.nongnu.org";
+    homepage = http://man-db.nongnu.org;
     description = "An implementation of the standard Unix documentation system accessed using the man command";
     license = licenses.gpl2;
     platforms = platforms.unix;
