From: "Marek Mahut" <marek.mahut@satoshilabs.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zziplib: CVE-2018-17828
Date: Sun, 16 Jun 2019 07:23:19 +0000
Message-ID: <63190.patch.63fb7d31a493@nixpkgs.nixlore.dev>
In-Reply-To: <63190@nixpkgs.nixlore.dev>
References: <63190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63190/commits/63fb7d31a49307a3717401d67977ae83f4307569
X-GitHub-Login: mmahut
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit f0d386ab9108fba0d0a71b5b323026a8cdf8d7a4)
---
 pkgs/development/libraries/zziplib/default.nix | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/zziplib/default.nix b/pkgs/development/libraries/zziplib/default.nix
index 6aede4e9653f..9328b6cc7468 100644
--- a/pkgs/development/libraries/zziplib/default.nix
+++ b/pkgs/development/libraries/zziplib/default.nix
@@ -1,4 +1,4 @@
-{ docbook_xml_dtd_412, fetchurl, stdenv, perl, python2, zip, xmlto, zlib }:
+{ docbook_xml_dtd_412, fetchurl, stdenv, perl, python2, zip, xmlto, zlib, fetchpatch }:
 
 stdenv.mkDerivation rec {
   name = "zziplib-${version}";
@@ -9,6 +9,13 @@ stdenv.mkDerivation rec {
     sha256 = "0i052a7shww0fzsxrdp3rd7g4mbzx7324a8ysbc0br7frpblcql4";
   };
 
+  patches = [
+    (fetchpatch {
+      url = "https://github.com/gdraheim/zziplib/commit/f609ae8971f3c0ce64d38276b778001d0bbfc84b.patch";
+      sha256 = "0p9s5ix7g98ramf66bf501h08whzd7fanfjp11gyz0manzywghp8";
+  })
+  ];
+
   postPatch = ''
     sed -i -e s,--export-dynamic,, configure
   '';
