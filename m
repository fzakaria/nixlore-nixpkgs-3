From: "koral" <koral@mailoo.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] aria2: added c-ares dependency + link ssl certificates.
Date: Wed, 18 Feb 2015 16:55:15 +0000
Message-ID: <6436.patch.c3a4de0b1710@nixpkgs.nixlore.dev>
In-Reply-To: <6436@nixpkgs.nixlore.dev>
References: <6436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6436/commits/c3a4de0b1710b53f2e08979cea16d123eae29619
X-GitHub-Login: k0ral
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/aria2/default.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/networking/aria2/default.nix b/pkgs/tools/networking/aria2/default.nix
index d235c241a058..84004b008d3c 100644
--- a/pkgs/tools/networking/aria2/default.nix
+++ b/pkgs/tools/networking/aria2/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, fetchurl, pkgconfig, openssl, libxml2, sqlite, zlib }:
+{ stdenv, fetchurl, pkgconfig, cacert, c-ares, openssl, libxml2, sqlite, zlib }:
 
 stdenv.mkDerivation rec {
   name = "aria2-${version}";
@@ -9,7 +9,11 @@ stdenv.mkDerivation rec {
     sha256 = "1cn4g4mcrnw67y23970a9bngl8nf2x9hh82lc59gz3xyxn8wljz2";
   };
 
-  buildInputs = [ pkgconfig openssl libxml2 sqlite zlib ];
+  buildInputs = [ pkgconfig c-ares openssl libxml2 sqlite zlib ];
+
+  propagatedBuildInputs = [ cacert ];
+
+  configureFlags = [ "--with-ca-bundle=${cacert}/etc/ca-bundle.crt" ];
 
   meta = with stdenv.lib; {
     homepage = http://aria2.sourceforge.net/;
