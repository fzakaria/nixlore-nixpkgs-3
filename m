From: "Will Dietz" <w@wdtz.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] tdb: 1.3.16 -> 1.4.0
Date: Tue, 26 Mar 2019 16:07:43 +0000
Message-ID: <58380.patch.6cfa213c46eb@nixpkgs.nixlore.dev>
In-Reply-To: <58380@nixpkgs.nixlore.dev>
References: <58380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58380/commits/6cfa213c46ebe2e777784da9b0e43fe190c30920
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/tdb/default.nix | 15 +++++++--------
 pkgs/top-level/all-packages.nix            |  2 +-
 2 files changed, 8 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/libraries/tdb/default.nix b/pkgs/development/libraries/tdb/default.nix
index 21f062998b40..4b5303f1debb 100644
--- a/pkgs/development/libraries/tdb/default.nix
+++ b/pkgs/development/libraries/tdb/default.nix
@@ -1,19 +1,18 @@
-{ stdenv, fetchurl, python2, pkgconfig, readline, libxslt
+{ stdenv, fetchurl, python, pkgconfig, which, readline, libxslt
 , docbook_xsl, docbook_xml_dtd_42, buildPackages
 }:
 
 stdenv.mkDerivation rec {
-  name = "tdb-1.3.16";
+  pname = "tdb";
+  version = "1.4.0";
 
   src = fetchurl {
-    url = "mirror://samba/tdb/${name}.tar.gz";
-    sha256 = "1ibcz466xwk1x6xvzlgzd5va4lyrjzm3rnjak29kkwk7cmhw4gva";
+    url = "mirror://samba/${pname}/${pname}-${version}.tar.gz";
+    sha256 = "0d9d2f1c83gmmq30bkfs50yb8399mr9xjjzscma4kyq0ajf75861";
   };
 
-  nativeBuildInputs = [ pkgconfig python2 ];
-  buildInputs = [
-    readline libxslt docbook_xsl docbook_xml_dtd_42
-  ];
+  nativeBuildInputs = [ pkgconfig python which docbook_xsl docbook_xml_dtd_42 ];
+  buildInputs = [ readline libxslt python ];
 
   preConfigure = ''
     patchShebangs buildtools/bin/waf
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index afa4c5866582..43d592727980 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -12924,7 +12924,7 @@ in
     python = python2;
   };
 
-  tdb = callPackage ../development/libraries/tdb {};
+  tdb = callPackage ../development/libraries/tdb { python = python3; };
 
   tecla = callPackage ../development/libraries/tecla { };
 
