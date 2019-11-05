From: "Claudio Bley" <cbley@exa-online.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/8] ntopng: Remove dependency on luajit
Date: Tue, 05 Nov 2019 22:08:09 +0000
Message-ID: <72862.patch.785a94309d24@nixpkgs.nixlore.dev>
In-Reply-To: <72862@nixpkgs.nixlore.dev>
References: <72862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72862/commits/785a94309d2401d1453e6baaacc1d0c6390d35cc
X-GitHub-Login: avdv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The project unconditionally uses the Lua version part of its source tree as
a third party module. They disabled the JIT compiler because of some memory issues.
---
 pkgs/tools/networking/ntopng/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/tools/networking/ntopng/default.nix b/pkgs/tools/networking/ntopng/default.nix
index 24f013557d25..800929a5b75d 100644
--- a/pkgs/tools/networking/ntopng/default.nix
+++ b/pkgs/tools/networking/ntopng/default.nix
@@ -1,10 +1,10 @@
 { stdenv, fetchFromGitHub, libpcap,/* gnutls, libgcrypt,*/ libxml2, glib
 , geoip, geolite-legacy, sqlite, which, autoreconfHook, mariadb, readline80
-, pkgconfig, groff, curl, json_c, luajit, zeromq, rrdtool, libmaxminddb
+, pkgconfig, groff, curl, json_c, zeromq, rrdtool, libmaxminddb
 }:
 
 # ntopng includes LuaJIT, mongoose, rrdtool and zeromq in its third-party/
-# directory, but we use luajit, zeromq, and rrdtool from nixpkgs
+# directory, but we use zeromq, and rrdtool from nixpkgs
 
 let
   ndpi = fetchFromGitHub {
@@ -35,7 +35,7 @@ in stdenv.mkDerivation rec {
   ];
 
   buildInputs = [ libpcap/* gnutls libgcrypt*/ libxml2 libmaxminddb glib geoip geolite-legacy
-    sqlite curl json_c luajit zeromq mariadb readline80 rrdtool ];
+    sqlite curl json_c zeromq mariadb readline80 rrdtool ];
 
   nativeBuildInputs = [ autoreconfHook groff pkgconfig which ];
 
