From: "GTrunsec" <gtrunsec@hardenedlinux.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] patched zeekctl and enable zeekctl
Date: Fri, 01 May 2020 05:29:50 +0000
Message-ID: <86435.patch.2840751a1013@nixpkgs.nixlore.dev>
In-Reply-To: <86435@nixpkgs.nixlore.dev>
References: <86435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86435/commits/2840751a10136377c41f9d38eaeb6ad4735d0b4e
X-GitHub-Login: GTrunSec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/ids/zeek/default.nix           | 23 +++++++++++++++----
 .../networking/ids/zeek/script.nix            |  1 +
 2 files changed, 20 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/networking/ids/zeek/default.nix b/pkgs/applications/networking/ids/zeek/default.nix
index e296a7761c3b..0a3f633762f7 100644
--- a/pkgs/applications/networking/ids/zeek/default.nix
+++ b/pkgs/applications/networking/ids/zeek/default.nix
@@ -1,26 +1,28 @@
 {stdenv, fetchurl, cmake, flex, bison, openssl, libpcap, zlib, file, curl
-, libmaxminddb, gperftools, python, swig, fetchpatch }:
+, libmaxminddb, gperftools, python, swig, fetchpatch, caf }:
 let
   preConfigure = (import ./script.nix);
 in
 stdenv.mkDerivation rec {
   pname = "zeek";
   version = "3.0.5";
-
+  confdir = "/var/lib/${pname}";
+  
   src = fetchurl {
     url = "https://download.zeek.org/zeek-${version}.tar.gz";
     sha256 = "031q56hxg9girl9fay6kqbx7li5kfm4s30aky4s1irv2b25cl6w2";
   };
 
   nativeBuildInputs = [ cmake flex bison file ];
-  buildInputs = [ openssl libpcap zlib curl libmaxminddb gperftools python swig ];
+  buildInputs = [ openssl libpcap zlib curl libmaxminddb gperftools python swig caf];
 
+  ZEEK_DIST = "${placeholder "out"}";
   #see issue https://github.com/zeek/zeek/issues/804 to modify hardlinking duplicate files.
   inherit preConfigure;
 
   enableParallelBuilding = true;
 
-  patches = stdenv.lib.optionals stdenv.cc.isClang [
+  patches =  [ ./zeekctl.patch ] ++ stdenv.lib.optionals stdenv.cc.isClang [
     # Fix pybind c++17 build with Clang. See: https://github.com/pybind/pybind11/issues/1604
     (fetchpatch {
       url = "https://github.com/pybind/pybind11/commit/759221f5c56939f59d8f342a41f8e2d2cacbc8cf.patch";
@@ -34,8 +36,21 @@ stdenv.mkDerivation rec {
     "-DPY_MOD_INSTALL_DIR=${placeholder "out"}/${python.sitePackages}"
     "-DENABLE_PERFTOOLS=true"
     "-DINSTALL_AUX_TOOLS=true"
+    "-DZEEK_ETC_INSTALL_DIR=${placeholder "out"}/etc"
+    "-DINSTALL_ZEEKCTL=true"
+    "-DCAF_ROOT_DIR=${caf}"
+    "-DZEEK_SPOOL_DIR=${confdir}/spool"
+    "-DZEEK_LOG_DIR=${confdir}/logs"
   ];
 
+  postFixup = ''
+        substituteInPlace $out/etc/zeekctl.cfg \
+         --replace "CfgDir = $out/etc" "CfgDir = ${confdir}/etc"
+         echo "scriptsdir = ${confdir}/scripts" >> $out/etc/zeekctl.cfg
+         echo "helperdir = ${confdir}/scripts/helpers" >> $out/etc/zeekctl.cfg
+  '';
+
+
   meta = with stdenv.lib; {
     description = "Powerful network analysis framework much different from a typical IDS";
     homepage = "https://www.zeek.org";
diff --git a/pkgs/applications/networking/ids/zeek/script.nix b/pkgs/applications/networking/ids/zeek/script.nix
index 10a2d11a1489..c1a4c0e01643 100644
--- a/pkgs/applications/networking/ids/zeek/script.nix
+++ b/pkgs/applications/networking/ids/zeek/script.nix
@@ -1,4 +1,5 @@
 ''
+   substituteInPlace zeek-config.in --subst-var ZEEK_DIST
    sed -i "1i##! test dpd" $PWD/scripts/base/frameworks/dpd/__load__.zeek
    sed -i "1i##! test x509" $PWD/scripts/base/files/x509/__load__.zeek
    sed -i "1i##! test files-extract" $PWD/scripts/base/files/extract/__load__.zeek
