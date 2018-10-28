From: "Tom Bereknyei" <tom@rebelliondefense.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] Add dydisxnix and libnixxml
Date: Sun, 28 Oct 2018 21:26:37 +0000
Message-ID: <49366.patch.7ceda4b39a78@nixpkgs.nixlore.dev>
In-Reply-To: <49366@nixpkgs.nixlore.dev>
References: <49366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49366/commits/7ceda4b39a78444f06e9eed464c10276819b2450
X-GitHub-Login: tomberek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/libnixxml/default.nix           | 27 +++++++++++++++
 .../package-management/disnix/default.nix     | 33 ++++++++++++++-----
 .../disnix/dydisnix/default.nix               | 12 +++----
 pkgs/top-level/all-packages.nix               |  2 ++
 4 files changed, 59 insertions(+), 15 deletions(-)
 create mode 100644 pkgs/development/libraries/libnixxml/default.nix

diff --git a/pkgs/development/libraries/libnixxml/default.nix b/pkgs/development/libraries/libnixxml/default.nix
new file mode 100644
index 000000000000..5741d4cb5b8a
--- /dev/null
+++ b/pkgs/development/libraries/libnixxml/default.nix
@@ -0,0 +1,27 @@
+{ fetchFromGitHub, stdenv, autoreconfHook, pkgconfig, libxml2, gd, glib, getopt, libxslt, nix }:
+
+stdenv.mkDerivation {
+  name = "libnixxml";
+  src = fetchFromGitHub {
+    owner = "svanderburg";
+    repo = "libnixxml";
+    rev = "54c04a5fdbc8661b2445a7527f499e0a77753a1a";
+    sha256 = "sha256-HKQnCkO1TDs1e0MDil0Roq4YRembqRHQvb7lK3GAftQ=";
+  };
+  configureFlags = [ "--with-gd" "--with-glib" ];
+  CFLAGS = "-Wall";
+  nativeBuildInputs = [ autoreconfHook ];
+  buildInputs = [ pkgconfig libxml2 gd.dev glib getopt libxslt nix ];
+  doCheck = false;
+  postPatch = ''
+    ./bootstrap
+  '';
+
+  meta = with stdenv.lib; {
+    description = "XML-based Nix-friendly data integration library";
+    homepage = https://github.com/svanderburg/libnixxml;
+    license = licenses.mit;
+    maintainers = with maintainers; [ tomberek ];
+    platforms = platforms.unix;
+  };
+}
diff --git a/pkgs/tools/package-management/disnix/default.nix b/pkgs/tools/package-management/disnix/default.nix
index a55fd33f8991..8c51e22dc94a 100644
--- a/pkgs/tools/package-management/disnix/default.nix
+++ b/pkgs/tools/package-management/disnix/default.nix
@@ -1,20 +1,35 @@
-{ stdenv, fetchurl, pkgconfig, glib, libxml2, libxslt, getopt, nixUnstable, dysnomia, libintl, libiconv }:
+{ stdenv, fetchFromGitHub, pkgconfig, glib, libxml2, libxslt, getopt, gettext, nixUnstable, dysnomia, libintl, libiconv, help2man, doclifter, docbook5, dblatex, doxygen, docbook5_xsl, libnixxml, autoreconfHook }:
 
-stdenv.mkDerivation {
-  name = "disnix-0.8";
+stdenv.mkDerivation rec {
+  name = "disnix-${version}";
+  version = "0.9.1";
 
-  src = fetchurl {
-    url = https://github.com/svanderburg/disnix/files/1756701/disnix-0.8.tar.gz;
-    sha256 = "02cmj1jqk5i90szjsn5csr7qb7n42v04rvl9syx0zi9sx9ldnb0w";
+  src = fetchFromGitHub {
+    owner = "svanderburg";
+    repo = "disnix";
+    rev = "f31ffc8d7d1bbeb197c6b4643d35ce300cf8e87a";
+    sha256 = "sha256-IBDPXM+put9h2aUbxS6TlBeLmautQ8aVPI/jjJjoo+M=";
   };
 
-  nativeBuildInputs = [ pkgconfig ];
-  buildInputs = [ glib libxml2 libxslt getopt nixUnstable libintl libiconv dysnomia ];
+  nativeBuildInputs = [ pkgconfig autoreconfHook help2man doclifter docbook5 dblatex doxygen docbook5_xsl ];
+  buildInputs = [ glib libxml2 libxslt getopt gettext nixUnstable libintl libiconv dysnomia libnixxml ];
+  postPatch = ''
+    ./bootstrap
+  '';
+  configureFlags = ''
+    --with-docbook-rng=${docbook5}/xml/rng/docbook
+    --with-docbook-xsl=${docbook5_xsl}/xml/xsl/docbook
+  '';
+
+  preConfigure = ''
+    # TeX needs a writable font cache.
+    export VARTEXFONTS=$TMPDIR/texfonts
+  '';
 
   meta = {
     description = "A Nix-based distributed service deployment tool";
     license = stdenv.lib.licenses.lgpl21Plus;
-    maintainers = [ stdenv.lib.maintainers.sander ];
+    maintainers = with stdenv.lib.maintainers; [ sander tomberek ];
     platforms = stdenv.lib.platforms.unix;
   };
 }
diff --git a/pkgs/tools/package-management/disnix/dydisnix/default.nix b/pkgs/tools/package-management/disnix/dydisnix/default.nix
index de4d74b1718e..552d2a106fba 100644
--- a/pkgs/tools/package-management/disnix/dydisnix/default.nix
+++ b/pkgs/tools/package-management/disnix/dydisnix/default.nix
@@ -1,18 +1,18 @@
-{ stdenv, fetchFromGitHub, autoconf, automake, libtool , pkgconfig, glib, libxml2, libxslt, getopt, nixUnstable, disnix }:
+{ stdenv, fetchFromGitHub, autoconf, automake, libtool , pkgconfig, glib, libxml2, libxslt, getopt, libiconv, gettext, nix, disnix, libnixxml }:
 
 stdenv.mkDerivation rec {
-  version="unstable-2018-04-26";
-  pname = "dydisnix";
+  version="2020-07-04";
+  name = "dydisnix-${version}";
 
   src = fetchFromGitHub {
     owner = "svanderburg";
     repo = "dydisnix";
-    rev = "671db6acbb782404dc45b8b642887e13660a237b";
-    sha256 = "0cydvhjy9jg7gz36wh8crvbwadlv59n498p7rh00kff397lpkrxw";
+    rev = "e99091f1c2329d562097e35faedee80622d387f0";
+    sha256 = "sha256-XKab2hNGtWDkIEMxE1vMvqQBTP9BvHTabBVfzpH57h0=";
   };
 
   nativeBuildInputs = [ pkgconfig autoconf automake libtool ];
-  buildInputs = [ glib libxml2 libxslt getopt nixUnstable disnix ];
+  buildInputs = [ glib libxml2 libxslt getopt nix disnix libiconv gettext libnixxml ];
   preConfigure = ''
     ./bootstrap
   '';
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 92c3908af159..4ceb4cdb40a9 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3881,6 +3881,8 @@ with pkgs;
 
   libngspice = callPackage ../development/libraries/libngspice { };
 
+  libnixxml = callPackage ../development/libraries/libnixxml { };
+
   libpointmatcher = callPackage ../development/libraries/libpointmatcher { };
 
   libtorrent = callPackage ../tools/networking/p2p/libtorrent { };
