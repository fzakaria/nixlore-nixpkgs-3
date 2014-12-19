From: "Matej Cotman" <cotman.matej@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] seafile: package seafile server 4.0.4
Date: Fri, 19 Dec 2014 13:38:41 +0000
Message-ID: <5395.patch.87d99b71548b@nixpkgs.nixlore.dev>
In-Reply-To: <5395@nixpkgs.nixlore.dev>
References: <5395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5395/commits/87d99b71548bdb1b2ca18b0ed0e770354c820ff1
X-GitHub-Login: matejc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/seafile-client/4.nix           | 36 +++++++++++++
 .../libraries/libsearpc/default.nix           | 18 +++----
 pkgs/misc/seafile-shared/4.nix                | 43 +++++++++++++++
 pkgs/servers/seafile/default.nix              | 53 +++++++++++++++++++
 pkgs/tools/networking/ccnet/4.nix             | 35 ++++++++++++
 pkgs/top-level/all-packages.nix               |  9 ++++
 6 files changed, 185 insertions(+), 9 deletions(-)
 create mode 100644 pkgs/applications/networking/seafile-client/4.nix
 create mode 100644 pkgs/misc/seafile-shared/4.nix
 create mode 100644 pkgs/servers/seafile/default.nix
 create mode 100644 pkgs/tools/networking/ccnet/4.nix

diff --git a/pkgs/applications/networking/seafile-client/4.nix b/pkgs/applications/networking/seafile-client/4.nix
new file mode 100644
index 000000000000..072d72b8f07a
--- /dev/null
+++ b/pkgs/applications/networking/seafile-client/4.nix
@@ -0,0 +1,36 @@
+{ stdenv, fetchurl, writeScript, pkgconfig, qt4, seafile-shared4, ccnet4
+, makeWrapper, cmake }:
+
+stdenv.mkDerivation rec
+{
+  version = "4.0.4";
+  name = "seafile-client-${version}";
+
+  src = fetchurl
+  {
+    url = "https://github.com/haiwen/seafile-client/archive/v${version}.tar.gz";
+    sha256 = "1xqxqvxg4kd452wk8g2nc40bpaxrhzsbjp1ll7d0asqry4zn89jb";
+  };
+
+  buildInputs = [ pkgconfig qt4 seafile-shared4 makeWrapper cmake ];
+
+  configurePhase = ''
+    cmake -DCMAKE_BUILD_TYPE=Release -DCMAKE_SKIP_BUILD_RPATH=ON -DCMAKE_INSTALL_PREFIX="$out" .
+  '';
+
+  buildPhase = "make -j1";
+
+  postInstall = ''
+    wrapProgram $out/bin/seafile-applet \
+      --suffix PATH : ${ccnet4}/bin:${seafile-shared4}/bin
+  '';
+
+  meta =
+  {
+    homepage = "https://github.com/haiwen/seafile-clients";
+    description = "Desktop client for Seafile, the Next-generation Open Source Cloud Storage";
+    license = stdenv.lib.licenses.asl20;
+    platforms = stdenv.lib.platforms.linux;
+    maintainers = [ stdenv.lib.maintainers.matejc ];
+  };
+}
diff --git a/pkgs/development/libraries/libsearpc/default.nix b/pkgs/development/libraries/libsearpc/default.nix
index d33ca9a15edd..b168594a8f1c 100644
--- a/pkgs/development/libraries/libsearpc/default.nix
+++ b/pkgs/development/libraries/libsearpc/default.nix
@@ -1,15 +1,15 @@
-{stdenv, fetchurl, automake, autoconf, pkgconfig, libtool, python, pythonPackages, glib, jansson}:
-
+{ stdenv, fetchgit, automake, autoconf, pkgconfig, libtool, python
+, pythonPackages, glib, jansson }:
 stdenv.mkDerivation rec
 {
-  version = "1.2.2";
-  seafileVersion = "3.0.4";
+  version = "v3.0-20140814";
   name = "libsearpc-${version}";
 
-  src = fetchurl
+  src = fetchgit
   {
-    url = "https://github.com/haiwen/libsearpc/archive/v${seafileVersion}.tar.gz";
-    sha256 = "0s5bqqajxfzyw4km6nhhx39nyq20gv0fxlf2v6ifipvnyk14850k";
+    url = "git://github.com/haiwen/libsearpc";
+    rev = "8998e7b2c5587f0b94c48db24e2952d08def5add";
+    sha256 = "1ha2bp0i2iy2bjxcdnmd3vw7jq85y29fdzmz5vqdqpsa584mv4kr";
   };
 
   patches = [ ./libsearpc.pc.patch ];
@@ -19,7 +19,7 @@ stdenv.mkDerivation rec
 
   preConfigure = "./autogen.sh";
 
-  buildPhase = "make -j1";
+  makeFlags = [ "-j1" ];
 
   meta =
   {
@@ -27,6 +27,6 @@ stdenv.mkDerivation rec
     description = "A simple and easy-to-use C language RPC framework (including both server side & client side) based on GObject System";
     license = stdenv.lib.licenses.lgpl3;
     platforms = stdenv.lib.platforms.linux;
-    maintainers = [ stdenv.lib.maintainers.calrama ];
+    maintainers = [ stdenv.lib.maintainers.calrama stdenv.lib.maintainers.matejc ];
   };
 }
diff --git a/pkgs/misc/seafile-shared/4.nix b/pkgs/misc/seafile-shared/4.nix
new file mode 100644
index 000000000000..9c284ad43455
--- /dev/null
+++ b/pkgs/misc/seafile-shared/4.nix
@@ -0,0 +1,43 @@
+{ stdenv, fetchurl, which, automake, autoconf, pkgconfig, libtool, vala, python
+, intltool, fuse, ccnet4, curl }:
+
+stdenv.mkDerivation rec
+{
+  version = "4.0.4";
+  name = "seafile-shared-${version}";
+
+  src = fetchurl
+  {
+    url = "https://github.com/haiwen/seafile/archive/v${version}.tar.gz";
+    sha256 = "1sx120n9is6w5i8lzvzi5w1855rnp252rr9m4r8rfvbslb2rpchh";
+  };
+
+  buildInputs = [ which automake autoconf pkgconfig libtool vala python intltool
+    fuse curl ];
+  propagatedBuildInputs = [ ccnet4 ];
+
+  preConfigure = ''
+  sed -ie 's|/bin/bash|/bin/sh|g' ./autogen.sh
+  ./autogen.sh
+  '';
+
+  configureFlags = "--disable-server --disable-console";
+
+  buildPhase = "make -j1";
+
+  postInstall = ''
+  # Remove seafile binary
+  rm -rf "$out/bin/seafile"
+  # Remove cli client binary
+  rm -rf "$out/bin/seaf-cli"
+  '';
+
+  meta =
+  {
+    homepage = "https://github.com/haiwen/seafile";
+    description = "Shared components of Seafile: seafile-daemon, libseafile, libseafile python bindings, manuals, and icons";
+    license = stdenv.lib.licenses.gpl3;
+    platforms = stdenv.lib.platforms.linux;
+    maintainers = [ stdenv.lib.maintainers.matejc ];
+  };
+}
diff --git a/pkgs/servers/seafile/default.nix b/pkgs/servers/seafile/default.nix
new file mode 100644
index 000000000000..9076d064c7e6
--- /dev/null
+++ b/pkgs/servers/seafile/default.nix
@@ -0,0 +1,53 @@
+{ stdenv, fetchurl, which, automake, autoconf, pkgconfig, libtool, vala, python
+, intltool, fuse, ccnet4, libarchive, libevhtp, libevent, acl, lzma, bzip2
+, attr, makeWrapper, gnutar }:
+let
+  libevent_openssl = libevent.override { use_openssl = true; };
+in
+stdenv.mkDerivation rec
+{
+  version = "4.0.4";
+  name = "seafile-server-${version}";
+
+  src = fetchurl
+  {
+    url = "https://github.com/haiwen/seafile/archive/v${version}.tar.gz";
+    sha256 = "1sx120n9is6w5i8lzvzi5w1855rnp252rr9m4r8rfvbslb2rpchh";
+  };
+
+  buildInputs = [ which automake autoconf pkgconfig libtool vala python intltool
+    fuse libarchive libevhtp libevent_openssl acl lzma bzip2 attr makeWrapper
+    gnutar ];
+  propagatedBuildInputs = [ ccnet4 ];
+
+  # seafile_topdir can be /var/lib/seafile/haiwen
+  # (or /data/haiwen, see http://manual.seafile.com/build_seafile/server.html)
+  # if you do not set seafile_topdir then application will try to make
+  # directories like /nix/pids/ because seafile executables are in /nix/store/...
+  preConfigure = ''
+    substituteInPlace controller/seafile-controller.c \
+      --replace "g_path_get_dirname (installpath);" "g_getenv (\"SEAFILE_TOPDIR\");"
+    sed -ie 's|/bin/bash|/bin/sh|g' ./autogen.sh
+    ./autogen.sh
+  '';
+
+  configureFlags = "--disable-client --enable-server";
+
+  buildPhase = "make -j1";
+
+  postInstall = ''
+    for i in $out/bin/*; do
+        wrapProgram $i \
+            --prefix PATH ':' $out/bin:${ccnet4}/bin
+    done
+  '';
+
+  meta =
+  {
+    homepage = "https://github.com/haiwen/seafile";
+    description = "Open source cloud storage with advanced features on privacy protection and teamwork";
+    license = stdenv.lib.licenses.gpl3;
+    platforms = stdenv.lib.platforms.linux;
+    maintainers = [ stdenv.lib.maintainers.matejc ];
+  };
+}
diff --git a/pkgs/tools/networking/ccnet/4.nix b/pkgs/tools/networking/ccnet/4.nix
new file mode 100644
index 000000000000..e077efba7152
--- /dev/null
+++ b/pkgs/tools/networking/ccnet/4.nix
@@ -0,0 +1,35 @@
+{ stdenv, fetchurl, which, automake, autoconf, pkgconfig, libtool, vala, python
+, libsearpc, libzdb, libuuid, libevent, sqlite, openssl }:
+
+stdenv.mkDerivation rec
+{
+  version = "4.0.4";
+  name = "ccnet-${version}";
+
+  src = fetchurl
+  {
+    url = "https://github.com/haiwen/ccnet/archive/v${version}.tar.gz";
+    sha256 = "15179dxgrnd9nyk7y4fkqhvjjg2k58dxs58zylm90hlb3kyjz0ak";
+  };
+
+  buildInputs = [ which automake autoconf pkgconfig libtool vala  python ];
+  propagatedBuildInputs = [ libsearpc libzdb libuuid libevent sqlite openssl ];
+
+  preConfigure = ''
+  sed -ie 's|/bin/bash|/bin/sh|g' ./autogen.sh
+  ./autogen.sh
+  '';
+
+  configureFlags = "--enable-server";
+
+  buildPhase = "make -j1";
+
+  meta =
+  {
+    homepage = "https://github.com/haiwen/ccnet";
+    description = "A framework for writing networked applications in C.";
+    license = stdenv.lib.licenses.gpl3Plus;
+    platforms = stdenv.lib.platforms.linux;
+    maintainers = [ stdenv.lib.maintainers.matejc ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 9bb4ab629e88..4b6b15bf8989 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -665,6 +665,8 @@ let
 
   ccnet = callPackage ../tools/networking/ccnet { };
 
+  ccnet4 = callPackage ../tools/networking/ccnet/4.nix { };
+
   cloud-init = callPackage ../tools/virtualization/cloud-init { };
 
   consul = callPackage ../servers/consul {
@@ -2366,6 +2368,8 @@ let
 
   sdcv = callPackage ../applications/misc/sdcv { };
 
+  seafile-server = callPackage ../servers/seafile { };
+
   sec = callPackage ../tools/admin/sec { };
 
   seccure = callPackage ../tools/security/seccure { };
@@ -5830,6 +5834,8 @@ let
   libevent14 = callPackage ../development/libraries/libevent/1.4.nix { };
   libevent = callPackage ../development/libraries/libevent { };
 
+  libevhtp = callPackage ../development/libraries/libevhtp { };
+
   libewf = callPackage ../development/libraries/libewf { };
 
   libexif = callPackage ../development/libraries/libexif { };
@@ -10699,6 +10705,7 @@ let
   };
 
   seafile-client = callPackage ../applications/networking/seafile-client { };
+  seafile-client4 = callPackage ../applications/networking/seafile-client/4.nix { };
 
   seeks = callPackage ../tools/networking/p2p/seeks { };
 
@@ -12722,6 +12729,8 @@ let
 
   seafile-shared = callPackage ../misc/seafile-shared { };
 
+  seafile-shared4 = callPackage ../misc/seafile-shared/4.nix { };
+
   slock = callPackage ../misc/screensavers/slock { };
 
   soundOfSorting = callPackage ../misc/sound-of-sorting { };
