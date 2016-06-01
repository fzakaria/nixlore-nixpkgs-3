From: "Hans-Harro Horn" <h.h.horn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/12] seafile: wrap binaries, fix sandbox build
Date: Wed, 01 Jun 2016 15:06:58 +0000
Message-ID: <15900.patch.e0fa63a1ff8f@nixpkgs.nixlore.dev>
In-Reply-To: <15900@nixpkgs.nixlore.dev>
References: <15900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15900/commits/e0fa63a1ff8f46600e018902eb4eb592639fecb2
X-GitHub-Login: h2horn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/seafile/default.nix   | 14 ++++++++++++--
 pkgs/top-level/python-packages.nix |  3 +++
 2 files changed, 15 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/seafile/default.nix b/pkgs/servers/seafile/default.nix
index 60bbb6d8be03..bf5608aa67bf 100644
--- a/pkgs/servers/seafile/default.nix
+++ b/pkgs/servers/seafile/default.nix
@@ -1,4 +1,4 @@
-{stdenv, fetchurl, which, automake, autoconf, pkgconfig, curl, libtool, libarchive, libevhtp-seafile, vala, python, intltool, fuse, ccnet, acl, attr, lzma, bzip2}:
+{stdenv, fetchurl, which, automake, autoconf, pkgconfig, curl, libtool, libarchive, libevhtp-seafile, vala, python, intltool, fuse, ccnet, acl, attr, lzma, bzip2, makeWrapper}:
 
 stdenv.mkDerivation rec
 {
@@ -10,7 +10,7 @@ stdenv.mkDerivation rec
     sha256 = "0kj6af695b9mrdfnvgw5zkkslncrqs035q3pna08anpa203vw4xq";
   };
 
-  buildInputs = [ which automake autoconf pkgconfig libtool libarchive libevhtp-seafile vala python intltool fuse ccnet curl acl attr lzma bzip2 ];
+  buildInputs = [ which automake autoconf pkgconfig libtool libarchive libevhtp-seafile vala python intltool fuse ccnet curl acl attr lzma bzip2 makeWrapper];
   propagatedBuildInputs = [ ccnet ];
 
   preConfigure = ''
@@ -20,6 +20,16 @@ stdenv.mkDerivation rec
 
   configureFlags = "--enable-client --enable-server";
 
+  postInstall = ''
+    wrapProgram $out/bin/seaf-cli \
+      --set PYTHONPATH "$PYTHONPATH:$(toPythonPath $out)" \
+      --set PATH "${ccnet}/bin:$out/bin"
+    wrapProgram $out/bin/seafile-admin \
+      --set PATH "${ccnet}/bin:$out/bin"
+    wrapProgram $out/bin/seafile-controller \
+      --set PATH "${ccnet}/bin:$out/bin"
+  '';
+
   meta = {
     description = "File syncing and sharing software with file encryption and group sharing, emphasis on reliability and high performance";
     homepage = "https://github.com/haiwen/seafile";
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 8ecbba92fb40..32e5ef5da262 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -9055,6 +9055,9 @@ in modules // {
 
     propagatedBuildInputs = with self; [ django sqlite3 ];
 
+    # missing util package
+    doCheck = false;
+
     meta = {
       description = "A reusable Django field that allows you to store validated JSON in your model";
       homepage = "https://github.com/bradjasper/django-jsonfield";
