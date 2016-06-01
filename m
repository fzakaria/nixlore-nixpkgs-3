From: "Hans-Harro Horn" <h.h.horn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/12] seafile: 5.0.7 -> 5.1.2, init seafile server
Date: Wed, 01 Jun 2016 15:06:54 +0000
Message-ID: <15900.patch.5e035eb45f34@nixpkgs.nixlore.dev>
In-Reply-To: <15900@nixpkgs.nixlore.dev>
References: <15900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15900/commits/5e035eb45f347e3c0cf3e4e1b0849e9c8b084d5c
X-GitHub-Login: h2horn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- enable server components
- replaces seafile-shared
- use own version of libevhtp (older version, cmake flags)
---
 lib/maintainers.nix               |  1 +
 pkgs/servers/seafile/default.nix  | 30 ++++++++++++++++++++++++++++++
 pkgs/servers/seafile/libevhtp.nix | 29 +++++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix   |  3 +++
 4 files changed, 63 insertions(+)
 create mode 100644 pkgs/servers/seafile/default.nix
 create mode 100644 pkgs/servers/seafile/libevhtp.nix

diff --git a/lib/maintainers.nix b/lib/maintainers.nix
index 198bb93c6be3..eff9568cef12 100644
--- a/lib/maintainers.nix
+++ b/lib/maintainers.nix
@@ -160,6 +160,7 @@
   hiberno = "Christian Lask <hiberno@hiberno.net>";
   hinton = "Tom Hinton <t@larkery.com>";
   hrdinka = "Christoph Hrdinka <c.nix@hrdinka.at>";
+  hhhorn = "Hans-Harro Horn <h.h.horn@gmail.com>";
   iand675 = "Ian Duncan <ian@iankduncan.com>";
   ianwookim = "Ian-Woo Kim <ianwookim@gmail.com>";
   domenkozar = "Domen Kozar <domen@dev.si>";
diff --git a/pkgs/servers/seafile/default.nix b/pkgs/servers/seafile/default.nix
new file mode 100644
index 000000000000..60bbb6d8be03
--- /dev/null
+++ b/pkgs/servers/seafile/default.nix
@@ -0,0 +1,30 @@
+{stdenv, fetchurl, which, automake, autoconf, pkgconfig, curl, libtool, libarchive, libevhtp-seafile, vala, python, intltool, fuse, ccnet, acl, attr, lzma, bzip2}:
+
+stdenv.mkDerivation rec
+{
+  version = "5.1.2";
+  name = "seafile-${version}";
+
+  src = fetchurl {
+    url = "https://github.com/haiwen/seafile/archive/v${version}-server.tar.gz";
+    sha256 = "0kj6af695b9mrdfnvgw5zkkslncrqs035q3pna08anpa203vw4xq";
+  };
+
+  buildInputs = [ which automake autoconf pkgconfig libtool libarchive libevhtp-seafile vala python intltool fuse ccnet curl acl attr lzma bzip2 ];
+  propagatedBuildInputs = [ ccnet ];
+
+  preConfigure = ''
+    patchShebangs ./autogen.sh
+    ./autogen.sh
+  '';
+
+  configureFlags = "--enable-client --enable-server";
+
+  meta = {
+    description = "File syncing and sharing software with file encryption and group sharing, emphasis on reliability and high performance";
+    homepage = "https://github.com/haiwen/seafile";
+    license = stdenv.lib.licenses.gpl2;
+    platforms = stdenv.lib.platforms.linux;
+    maintainers = with stdenv.lib.maintainers; [ calrama hhhorn ];
+  };
+}
diff --git a/pkgs/servers/seafile/libevhtp.nix b/pkgs/servers/seafile/libevhtp.nix
new file mode 100644
index 000000000000..45e775db6740
--- /dev/null
+++ b/pkgs/servers/seafile/libevhtp.nix
@@ -0,0 +1,29 @@
+{ stdenv, fetchurl, cmake, openssl, libevent }:
+
+stdenv.mkDerivation rec {
+  name = "libevhtp-seafile-${version}";
+  version = "1.2.9";
+
+  src = fetchurl {
+    url = "https://github.com/ellzey/libevhtp/archive/${version}.tar.gz";
+    sha256 = "0z59qjrmz20ifb7ak03bvj2bxbpl038vd6301dgbw4ajmdfi4iba";
+  };
+
+  buildInputs = [ cmake openssl libevent ];
+
+  cmakeFlags = "-DEVHTP_DISABLE_SSL=ON -DEVHTP_BUILD_SHARED=ON";
+
+  preConfigure = ''
+    cmakeFlags+=-DCMAKE_INSTALL_PREFIX=$out
+  '';
+
+  buildPhase = "cmake";
+
+  meta = with stdenv.lib; {
+    description = "A more flexible replacement for libevent's httpd API";
+    homepage = "https://github.com/ellzey/libevhtp";
+    license = licenses.bsd3;
+    maintainers = with maintainers; [ hhhorn ];
+    platforms = platforms.linux;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 88bbeca62121..54f467e0945d 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3265,6 +3265,9 @@ in
 
   sdl-jstest = callPackage ../tools/misc/sdl-jstest { };
 
+  seafile = callPackage ../servers/seafile { };
+  libevhtp-seafile = callPackage ../servers/seafile/libevhtp.nix { };
+
   sec = callPackage ../tools/admin/sec { };
 
   seccure = callPackage ../tools/security/seccure { };
