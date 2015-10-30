From: "Robbin C" <robbinch33@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] collectd: 5.4.2 -> 5.5.0
Date: Fri, 30 Oct 2015 02:25:04 +0000
Message-ID: <10708.patch.7a7e37743bb4@nixpkgs.nixlore.dev>
In-Reply-To: <10708@nixpkgs.nixlore.dev>
References: <10708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10708/commits/7a7e37743bb4945957d4bb0fb4fdfd1258bc1a78
X-GitHub-Login: robbinch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/system/collectd/default.nix | 15 ++++++++-------
 1 file changed, 8 insertions(+), 7 deletions(-)

diff --git a/pkgs/tools/system/collectd/default.nix b/pkgs/tools/system/collectd/default.nix
index 80d9d2d98efb..0c9e8b9e932f 100644
--- a/pkgs/tools/system/collectd/default.nix
+++ b/pkgs/tools/system/collectd/default.nix
@@ -1,8 +1,9 @@
-{ stdenv, fetchurl
+{ stdenv, fetchurl, libtool
 # optional:
 , pkgconfig ? null  # most of the extra deps need pkgconfig to be found
 , curl ? null
 , iptables ? null
+, libatasmart ? null
 , libcredis ? null
 , libdbi ? null
 , libgcrypt ? null
@@ -26,18 +27,18 @@
 }:
 
 stdenv.mkDerivation rec {
-  name = "collectd-5.4.2";
+  name = "collectd-5.5.0";
 
   src = fetchurl {
     url = "http://collectd.org/files/${name}.tar.bz2";
-    sha256 = "14z3qkqbmfjvqvcb2v17480f7c8j7wa49myk0zlxpd9qq40fk2cp";
+    sha256 = "124yar5jl1mi8c9lzhcqp9ld3q7nzkrql1s5871ivphhbk7q8xl4";
   };
 
   buildInputs = [
-    pkgconfig curl iptables libcredis libdbi libgcrypt libmemcached cyrus_sasl
-    libmodbus libnotify gdk_pixbuf liboping libpcap libsigrok libvirt
-    lm_sensors libxml2 lvm2 mysql.lib postgresql protobufc rabbitmq-c rrdtool
-    varnish yajl
+    pkgconfig curl libtool iptables libcredis libdbi libgcrypt libmemcached
+    cyrus_sasl libatasmart libmodbus libnotify gdk_pixbuf liboping libpcap
+    libsigrok libvirt lm_sensors libxml2 lvm2 mysql.lib postgresql protobufc
+    rabbitmq-c rrdtool varnish yajl
   ];
 
   # for some reason libsigrok isn't auto-detected
