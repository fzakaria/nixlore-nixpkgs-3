From: "Claudio Bley" <cbley@exa-online.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/8] Move `autoreconfHook`, `groff`... into `nativeBuildInputs`
Date: Tue, 05 Nov 2019 22:08:04 +0000
Message-ID: <72862.patch.6da0ed5ac376@nixpkgs.nixlore.dev>
In-Reply-To: <72862@nixpkgs.nixlore.dev>
References: <72862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72862/commits/6da0ed5ac3765bf56dba599fe82aa5a57a9bc77e
X-GitHub-Login: avdv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* remove git from buildInputs
---
 pkgs/tools/networking/ntopng/default.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/tools/networking/ntopng/default.nix b/pkgs/tools/networking/ntopng/default.nix
index 33af36a40ae1..f1c5b3cd21bd 100644
--- a/pkgs/tools/networking/ntopng/default.nix
+++ b/pkgs/tools/networking/ntopng/default.nix
@@ -1,5 +1,5 @@
 { stdenv, fetchurl, fetchFromGitHub, libpcap,/* gnutls, libgcrypt,*/ libxml2, glib
-, geoip, geolite-legacy, sqlite, which, autoreconfHook, git, mariadb, readline80
+, geoip, geolite-legacy, sqlite, which, autoreconfHook, mariadb, readline80
 , pkgconfig, groff, curl, json_c, luajit, zeromq, rrdtool, libmaxminddb
 }:
 
@@ -27,8 +27,9 @@ in stdenv.mkDerivation rec {
   ];
 
   buildInputs = [ libpcap/* gnutls libgcrypt*/ libxml2 libmaxminddb glib geoip geolite-legacy
-    sqlite which autoreconfHook git pkgconfig groff curl json_c luajit zeromq mariadb readline80
-    rrdtool ];
+    sqlite curl json_c luajit zeromq mariadb readline80 rrdtool ];
+
+  nativeBuildInputs = [ autoreconfHook groff pkgconfig which ];
 
   autoreconfPhase = ''
     substituteInPlace autogen.sh --replace "/bin/rm" "rm"
