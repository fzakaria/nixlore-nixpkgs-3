From: "Bas van Dijk" <v.dijk.bas@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] syslog-ng: 3.6.2 -> 3.9.1
Date: Mon, 13 Feb 2017 17:12:03 +0000
Message-ID: <22752.patch.020fb2cce168@nixpkgs.nixlore.dev>
In-Reply-To: <22752@nixpkgs.nixlore.dev>
References: <22752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22752/commits/020fb2cce1684e84da2b584374a85e4d5f36fae1
X-GitHub-Login: basvandijk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This should fix: https://github.com/NixOS/nixpkgs/issues/20153
---
 pkgs/tools/system/syslog-ng/default.nix | 39 ++++++++++++++++++++-----
 1 file changed, 31 insertions(+), 8 deletions(-)

diff --git a/pkgs/tools/system/syslog-ng/default.nix b/pkgs/tools/system/syslog-ng/default.nix
index 7c7d5df4df8f..01aa0d1b01bd 100644
--- a/pkgs/tools/system/syslog-ng/default.nix
+++ b/pkgs/tools/system/syslog-ng/default.nix
@@ -1,17 +1,40 @@
-{ stdenv, fetchurl, eventlog, pkgconfig, glib, python, systemd, perl
-, riemann_c_client, protobufc, pcre, yacc }:
+{ stdenv, fetchgit, autoconf, autoconf-archive, automake, libtool, flex, openssl
+, eventlog, pkgconfig, glib, python, systemd, perl
+, riemann_c_client, protobufc, pcre, yacc, which }:
 
 stdenv.mkDerivation rec {
   name = "syslog-ng-${version}";
+  version = "3.9.1";
 
-  version = "3.6.2";
-
-  src = fetchurl {
-    url = "http://www.balabit.com/downloads/files?path=/syslog-ng/sources/${version}/source/syslog-ng_${version}.tar.gz";
-    sha256 = "0qc21mwajk6xrra3gqy2nvaza5gq62psamq4ayphj7lqabdglizg";
+  src = fetchgit {
+    url = "https://github.com/balabit/syslog-ng.git";
+    rev = "59aa4e5d9396d293aae021746214b97d7fe0a8ee"; # tag: syslog-ng-3.9.1
+    sha256 = "15lalqf6dmpm4nr1pp0f2p0a6wbckkrh1k83vhp9ws0by5m8m66r";
   };
 
-  buildInputs = [ eventlog pkgconfig glib python systemd perl riemann_c_client protobufc yacc pcre ];
+  buildInputs = [
+    autoconf
+    autoconf-archive
+    automake
+    libtool
+    which
+    flex
+    openssl
+    eventlog
+    pkgconfig
+    glib
+    python
+    systemd
+    perl
+    riemann_c_client
+    protobufc
+    yacc
+    pcre
+  ];
+
+  preConfigure = ''
+    ./autogen.sh
+  '';
 
   configureFlags = [
     "--enable-dynamic-linking"
