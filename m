From: "Sheena Artrip" <sheena.artrip@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libcollectdclient: make client derive from collectd package
Date: Fri, 18 Mar 2016 03:27:26 +0000
Message-ID: <14002.patch.0bffa2f1a9c7@nixpkgs.nixlore.dev>
In-Reply-To: <14002@nixpkgs.nixlore.dev>
References: <14002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14002/commits/0bffa2f1a9c7681c14c5855e8ab6a03a7f462fbf
X-GitHub-Login: sheenobu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

collectd: split version and name

libcollectdclient: make client derive from collectd package
---
 .../libraries/libcollectdclient/default.nix    | 18 ++++++------------
 pkgs/tools/system/collectd/default.nix         |  4 ++--
 2 files changed, 8 insertions(+), 14 deletions(-)

diff --git a/pkgs/development/libraries/libcollectdclient/default.nix b/pkgs/development/libraries/libcollectdclient/default.nix
index f06fcec84126..f6d9d7ca69b8 100644
--- a/pkgs/development/libraries/libcollectdclient/default.nix
+++ b/pkgs/development/libraries/libcollectdclient/default.nix
@@ -1,14 +1,9 @@
-{ stdenv, fetchurl }:
+{ stdenv, fetchurl, collectd }:
+with stdenv.lib;
 
-stdenv.mkDerivation rec {
-  version = "5.5.0";
-  name = "libcollectdclient-${version}";
-  tarname = "collectd-${version}";
-
-  src = fetchurl {
-    url = "http://collectd.org/files/${tarname}.tar.bz2";
-    sha256 = "847684cf5c10de1dc34145078af3fcf6e0d168ba98c14f1343b1062a4b569e88";
-  };
+overrideDerivation collectd (oldAttrs: {
+  name = "libcollectdclient-${collectd.version}";
+  buildInputs = [ ];
 
   configureFlags = [
     "--without-daemon"
@@ -18,8 +13,7 @@ stdenv.mkDerivation rec {
     "-C src/libcollectdclient/"
   ];
 
-  NIX_CFLAGS_COMPILE = "-Wno-error=cpp";
-
+}) // {
   meta = with stdenv.lib; {
     description = "C Library for collectd, a daemon which collects system performance statistics periodically";
     homepage = http://collectd.org;
diff --git a/pkgs/tools/system/collectd/default.nix b/pkgs/tools/system/collectd/default.nix
index a1d676d708df..5f42e39871a4 100644
--- a/pkgs/tools/system/collectd/default.nix
+++ b/pkgs/tools/system/collectd/default.nix
@@ -30,9 +30,9 @@
 , varnish ? null
 , yajl ? null
 }:
-
 stdenv.mkDerivation rec {
-  name = "collectd-5.5.0";
+  version = "5.5.0";
+  name = "collectd-${version}";
 
   src = fetchurl {
     url = "http://collectd.org/files/${name}.tar.bz2";
