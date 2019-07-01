From: "Robert Scott" <code@humanleg.org.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] powerdns: add patches fixing CVE-2019-10162, CVE-2019-10163
Date: Mon, 01 Jul 2019 00:47:26 +0000
Message-ID: <63969.patch.ebd4bd2c20f6@nixpkgs.nixlore.dev>
In-Reply-To: <63969@nixpkgs.nixlore.dev>
References: <63969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63969/commits/ebd4bd2c20f697103efb42fa73b5a22c52db984f
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

thanks, debian!
---
 pkgs/servers/dns/powerdns/default.nix | 15 ++++++++++++++-
 1 file changed, 14 insertions(+), 1 deletion(-)

diff --git a/pkgs/servers/dns/powerdns/default.nix b/pkgs/servers/dns/powerdns/default.nix
index 722ae26b166a..99032ca660cf 100644
--- a/pkgs/servers/dns/powerdns/default.nix
+++ b/pkgs/servers/dns/powerdns/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, fetchurl, pkgconfig
+{ stdenv, fetchurl, pkgconfig, fetchpatch
 , boost, libyamlcpp, libsodium, sqlite, protobuf, botan2, libressl
 , mysql57, postgresql, lua, openldap, geoip, curl, opendbx, unixODBC
 }:
@@ -12,6 +12,19 @@ stdenv.mkDerivation rec {
     sha256 = "11c4r0mbq6ybbihm0jbl9hspb01pj1gi6x3m374liw9jij7dw8b4";
   };
 
+  patches = [
+    (fetchpatch {
+      name = "CVE-2019-10162-4.1.8-invalidrecords.patch";
+      url = "https://sources.debian.org/data/main/p/pdns/4.1.6-3/debian/patches/CVE-2019-10162-4.1.8-invalidrecords.patch";
+      sha256 = "0960351p20fm0vjd0k5p7bcf2kvnikkzbxzp2wm8bwhcx12jlyll";
+    })
+    (fetchpatch {
+      name = "CVE-2019-10163-4.1.8-busyloop.patch";
+      url = "https://sources.debian.org/data/main/p/pdns/4.1.6-3/debian/patches/CVE-2019-10163-4.1.8-busyloop.patch";
+      sha256 = "0z12frdki1vidskiyin0m6jza88p7535igyj712s5sq8rw5xxz6x";
+    })
+  ];
+
   nativeBuildInputs = [ pkgconfig ];
   buildInputs = [
     boost mysql57.connector-c postgresql lua openldap sqlite protobuf geoip
