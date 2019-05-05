From: "Yorick van Pelt" <yorick@yorickvanpelt.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rtorrent-ps, libtorrent-ps: init at 1.1-37c9d4b
Date: Sun, 05 May 2019 11:02:28 +0000
Message-ID: <60982.patch.1f549d4b5655@nixpkgs.nixlore.dev>
In-Reply-To: <60982@nixpkgs.nixlore.dev>
References: <60982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60982/commits/1f549d4b56550ed4e76648acb6d9a4a070009a2e
X-GitHub-Login: yorickvP
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/p2p/libtorrent/default.nix     |  8 ++-
 pkgs/tools/networking/p2p/libtorrent/ps.nix   | 42 +++++++++++++++
 .../tools/networking/p2p/rtorrent/default.nix | 19 ++-----
 pkgs/tools/networking/p2p/rtorrent/ps.nix     | 53 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 5 files changed, 103 insertions(+), 21 deletions(-)
 create mode 100644 pkgs/tools/networking/p2p/libtorrent/ps.nix
 create mode 100644 pkgs/tools/networking/p2p/rtorrent/ps.nix

diff --git a/pkgs/tools/networking/p2p/libtorrent/default.nix b/pkgs/tools/networking/p2p/libtorrent/default.nix
index 9c6f5eec11b7..b78f396055fd 100644
--- a/pkgs/tools/networking/p2p/libtorrent/default.nix
+++ b/pkgs/tools/networking/p2p/libtorrent/default.nix
@@ -1,7 +1,7 @@
 # NOTE: this is rakshava's version of libtorrent, used mainly by rtorrent
 # This is NOT libtorrent-rasterbar, used by Deluge, qbitttorent, and others
 { stdenv, fetchFromGitHub, pkgconfig
-, libtool, autoconf, automake, cppunit
+, autoreconfHook, cppunit
 , openssl, libsigcxx, zlib }:
 
 stdenv.mkDerivation rec {
@@ -15,10 +15,8 @@ stdenv.mkDerivation rec {
     sha256 = "027qanwcisxhx0bq8dn8cpg8563q0k2pm8ls278f04n7jqvvwkp0";
   };
 
-  nativeBuildInputs = [ pkgconfig ];
-  buildInputs = [ libtool autoconf automake cppunit openssl libsigcxx zlib ];
-
-  preConfigure = "./autogen.sh";
+  nativeBuildInputs = [ autoreconfHook pkgconfig ];
+  buildInputs = [ cppunit openssl libsigcxx zlib ];
 
   meta = with stdenv.lib; {
     inherit (src.meta) homepage;
diff --git a/pkgs/tools/networking/p2p/libtorrent/ps.nix b/pkgs/tools/networking/p2p/libtorrent/ps.nix
new file mode 100644
index 000000000000..b6b393cc6ea9
--- /dev/null
+++ b/pkgs/tools/networking/p2p/libtorrent/ps.nix
@@ -0,0 +1,42 @@
+{ stdenv, libtorrent, openssl, openssl_1_1, fetchFromGitHub }:
+let
+  ps = fetchFromGitHub {
+    rev = "37c9d4b45be2ab5f0b7ff9123c471fd517c22033";
+    owner = "pyroscope";
+    repo = "rtorrent-ps";
+    sha256 = "1hl7mwndra30q3bcjprzqh2j9dirx6ym8mzamgydp1iywk0dqdwj";
+  };
+  libtorrent_0_13_6 = libtorrent.overrideAttrs (o: rec {
+    name = "libtorrent-${version}";
+    version = "0.13.6";
+    src = fetchFromGitHub {
+      owner = "rakshasa";
+      repo = "libtorrent";
+      rev = "${version}";
+      sha256 = "1rvrxgb131snv9r6ksgzmd74rd9z7q46bhky0zazz7dwqqywffcp";
+    };
+  });
+in
+libtorrent_0_13_6.overrideAttrs (o: rec {
+  version = "1.1-${builtins.substring 0 7 ps.rev}";
+  name = "libtorrent-ps-${version}";
+  buildInputs = (stdenv.lib.remove openssl o.buildInputs) ++ [ openssl_1_1 ];
+  patches = (o.patches or []) ++ (map (x: "${ps}/patches/${x}") [
+    "backport*_${o.version}_*.patch"
+    "backport*_all_*.patch"
+    "lt-base-cppunit-pkgconfig.patch" # 0.13.6
+    "lt-open-ssl-1.1.patch"
+    "lt-ps-*_${o.version}.patch"
+    "lt-ps-*_all.patch"
+  ]);
+  enableParallelBuilding = true;
+
+  meta = with stdenv.lib; {
+    homepage = https://github.com/pyroscope/rtorrent-ps;
+    description = "BitTorrent library written in C++ for use with rtorrent-ps";
+
+    platforms = platforms.unix;
+    maintainers = with maintainers; [ yorickvp ];
+    license = licenses.gpl2Plus;
+  };
+})
diff --git a/pkgs/tools/networking/p2p/rtorrent/default.nix b/pkgs/tools/networking/p2p/rtorrent/default.nix
index 63652557efa5..e3ea242f8d44 100644
--- a/pkgs/tools/networking/p2p/rtorrent/default.nix
+++ b/pkgs/tools/networking/p2p/rtorrent/default.nix
@@ -1,10 +1,7 @@
 { stdenv, fetchurl, fetchFromGitHub, pkgconfig
-, libtool, autoconf, automake, cppunit
+, autoreconfHook, cppunit
 , libtorrent, ncurses, libsigcxx, curl
 , zlib, openssl, xmlrpc_c
-
-# This no longer works
-, colorSupport ? false
 }:
 
 stdenv.mkDerivation rec {
@@ -18,21 +15,11 @@ stdenv.mkDerivation rec {
     sha256 = "0a9dk3cz56f7gad8ghsma79iy900rwdvzngs6k6x08nlwaqid8ga";
   };
 
-  nativeBuildInputs = [ pkgconfig ];
+  nativeBuildInputs = [ autoreconfHook pkgconfig ];
   buildInputs = [
-    libtool autoconf automake cppunit
-    libtorrent ncurses libsigcxx curl zlib openssl xmlrpc_c
+    cppunit libtorrent ncurses libsigcxx curl zlib openssl xmlrpc_c
   ];
 
-  # Optional patch adds support for custom configurable colors
-  # https://github.com/Chlorm/chlorm_overlay/blob/master/net-p2p/rtorrent/README.md
-  patches = stdenv.lib.optional colorSupport (fetchurl {
-    url = "https://gist.githubusercontent.com/codyopel/a816c2993f8013b5f4d6/raw/b952b32da1dcf14c61820dfcf7df00bc8918fec4/rtorrent-color.patch";
-    sha256 = "00gcl7yq6261rrfzpz2k8bd7mffwya0ifji1xqcvhfw50syk8965";
-  });
-
-  preConfigure = "./autogen.sh";
-
   configureFlags = [ "--with-xmlrpc-c" "--with-posix-fallocate" ];
 
   postInstall = ''
diff --git a/pkgs/tools/networking/p2p/rtorrent/ps.nix b/pkgs/tools/networking/p2p/rtorrent/ps.nix
new file mode 100644
index 000000000000..f2ddd9562eab
--- /dev/null
+++ b/pkgs/tools/networking/p2p/rtorrent/ps.nix
@@ -0,0 +1,53 @@
+{ stdenv, rtorrent, openssl, openssl_1_1, libtorrent, libtorrent-ps, fetchFromGitHub }:
+let
+  ps = fetchFromGitHub {
+    rev = "37c9d4b45be2ab5f0b7ff9123c471fd517c22033";
+    owner = "pyroscope";
+    repo = "rtorrent-ps";
+    sha256 = "1hl7mwndra30q3bcjprzqh2j9dirx6ym8mzamgydp1iywk0dqdwj";
+  };
+  rtorrent_0_9_6 = rtorrent.overrideAttrs (o: rec {
+    name = "rtorrent-${version}";
+    version = "0.9.6";
+    src = fetchFromGitHub {
+      owner = "rakshasa";
+      repo = "rtorrent";
+      rev = "${version}";
+      sha256 = "0iyxmjr1984vs7hrnxkfwgrgckacqml0kv4bhj185w9bhjqvgfnf";
+    };
+  });
+in
+
+rtorrent_0_9_6.overrideAttrs (o: rec {
+  version = "1.1-${builtins.substring 0 7 ps.rev}";
+  name = "rtorrent-ps-${version}";
+  buildInputs = (stdenv.lib.subtractLists [ libtorrent openssl ] o.buildInputs) ++ [ libtorrent-ps openssl_1_1 ];
+  
+  patches = (o.patches or []) ++ (map (x: "${ps}/patches/${x}") [
+    "backport*_${o.version}_*.patch"
+    "rt-base-cppunit-pkgconfig.patch"
+    "ps-*_all.patch"
+    "ps-*_${o.version}.patch"
+    "pyroscope.patch"
+    "ui_pyroscope.patch"
+  ]);
+  
+  postPatch = ''
+    ln -s ${ps}/patches/*.{cc,h} src/
+    RT_HEX_VERSION=$(printf "0x%02X%02X%02X" ${stdenv.lib.replaceChars ["."] [" "] o.version})
+    sed -i -e "s:\\(AC_DEFINE(HAVE_CONFIG_H.*\\):\1  AC_DEFINE(RT_HEX_VERSION, "$RT_HEX_VERSION", for CPP if checks):" configure.ac
+    grep "AC_DEFINE.*API_VERSION" configure.ac >/dev/null || sed -i -e "s:\\(AC_DEFINE(HAVE_CONFIG_H.*\\):\1  AC_DEFINE(API_VERSION, 0, api version):" configure.ac
+    sed -i -e 's/rTorrent \" VERSION/rTorrent PS-'"${version}"' " VERSION/' src/ui/download_list.cc
+  '';
+  
+  enableParallelBuilding = true;
+  
+  meta = with stdenv.lib; {
+    homepage = https://github.com/pyroscope/rtorrent-ps;
+    description = "Extended rTorrent distribution with UI enhancements, colorization, and some added features";
+
+    platforms = platforms.unix;
+    maintainers = with maintainers; [ yorickvp ];
+    license = licenses.gpl2Plus;
+  };
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index b86fa5c3d087..e2c1fcf9111b 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -4222,6 +4222,7 @@ in
   libnids = callPackage ../tools/networking/libnids { };
 
   libtorrent = callPackage ../tools/networking/p2p/libtorrent { };
+  libtorrent-ps = callPackage ../tools/networking/p2p/libtorrent/ps.nix { };
 
   libmpack = callPackage ../development/libraries/libmpack { };
 
@@ -5524,6 +5525,7 @@ in
   rsstail = callPackage ../applications/networking/feedreaders/rsstail { };
 
   rtorrent = callPackage ../tools/networking/p2p/rtorrent { };
+  rtorrent-ps = callPackage ../tools/networking/p2p/rtorrent/ps.nix { };
 
   rubber = callPackage ../tools/typesetting/rubber { };
 
