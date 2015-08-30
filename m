From: "Marius Bakke" <m.bakke@warwick.ac.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] man-db: fully qualify run-time dependencies
Date: Sun, 30 Aug 2015 14:02:12 +0000
Message-ID: <9554.patch.321c3a3658a3@nixpkgs.nixlore.dev>
In-Reply-To: <9554@nixpkgs.nixlore.dev>
References: <9554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9554/commits/321c3a3658a394dbfce1448fb89d57b2c7c95f34
X-GitHub-Login: mbakke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/man-db/default.nix | 24 +++++++++++-------------
 1 file changed, 11 insertions(+), 13 deletions(-)

diff --git a/pkgs/tools/misc/man-db/default.nix b/pkgs/tools/misc/man-db/default.nix
index b731c0409f31..555423c44768 100644
--- a/pkgs/tools/misc/man-db/default.nix
+++ b/pkgs/tools/misc/man-db/default.nix
@@ -1,4 +1,5 @@
-{ stdenv, fetchurl, pkgconfig, libpipeline, db, groff }:
+{ stdenv, fetchurl, pkgconfig, libpipeline, db
+, groff, less, gzip, bzip2, xz}:
  
 stdenv.mkDerivation rec {
   name = "man-db-2.7.2";
@@ -8,24 +9,21 @@ stdenv.mkDerivation rec {
     sha256 = "14p4sr57qc02gfnpybcnv33fb7gr266iqsyq7z4brs6wa6plwrr2";
   };
   
-  buildInputs = [ pkgconfig libpipeline db groff ];
+  buildInputs = [ pkgconfig libpipeline db groff
+                less gzip bzip2 xz ];
   
   configureFlags = [
     "--disable-setuid"
-    "--sysconfdir=/etc"
+    "--sysconfdir=\${out}/etc"
     "--localstatedir=/var"
     "--with-systemdtmpfilesdir=\${out}/lib/tmpfiles.d"
-  ];
+    "--with-pager=${less}/bin/less"
+    "--with-gzip=${gzip}/bin/gzip"
+    "--with-bzip2=${bzip2}/bin/bzip2"
+    "--with-xz=${xz}/bin/xz"
+  ] ++ map (exe: "--with-" + exe + "=${groff}/bin/" + exe) [ "nroff" "eqn" "neqn" "tbl" "refer" "pic"];
 
-  installFlags = [ "DESTDIR=\${out}" ];
-
-  postInstall = ''
-    mv $out/$out/* $out
-    DIR=$out/$out
-    while rmdir $DIR 2>/dev/null; do
-      DIR="$(dirname "$DIR")"
-    done
-  '';
+  doCheck = true;
 
   meta = with stdenv.lib; {
     homepage = "http://man-db.nongnu.org";
