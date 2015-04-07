From: "_1126" <mail@elfsechsundzwanzig.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] isync: adds cyrus_sasl to (re)enable authentication
Date: Tue, 07 Apr 2015 09:44:23 +0000
Message-ID: <7232.patch.8b7ef380e54f@nixpkgs.nixlore.dev>
In-Reply-To: <7232@nixpkgs.nixlore.dev>
References: <7232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7232/commits/8b7ef380e54f75038df26cf9b382a6af70ae4a8a
X-GitHub-Login: christianlask
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/isync/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/networking/isync/default.nix b/pkgs/tools/networking/isync/default.nix
index d5695709a3cd..47efe53c0a97 100644
--- a/pkgs/tools/networking/isync/default.nix
+++ b/pkgs/tools/networking/isync/default.nix
@@ -1,4 +1,4 @@
-{ fetchurl, stdenv, openssl, pkgconfig, db }:
+{ fetchurl, stdenv, openssl, pkgconfig, db, cyrus_sasl }:
 
 stdenv.mkDerivation rec {
   name = "isync-1.2.0";
@@ -8,7 +8,7 @@ stdenv.mkDerivation rec {
     sha256 = "0n8fwvv88h7ps7qs122kgh1yx5308765fiwqav5h7m272vg7hf43";
   };
 
-  buildInputs = [ openssl pkgconfig db ];
+  buildInputs = [ openssl pkgconfig db cyrus_sasl ];
 
   meta = {
     homepage = http://isync.sourceforge.net/;
