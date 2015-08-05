From: "Thomas Strobel" <ts468@cam.ac.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] strongswan: fix resolvconf plugin
Date: Wed, 05 Aug 2015 10:14:05 +0000
Message-ID: <9120.patch.9011f117f2da@nixpkgs.nixlore.dev>
In-Reply-To: <9120@nixpkgs.nixlore.dev>
References: <9120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9120/commits/9011f117f2daea34760b669749d75a29ed0be88d
X-GitHub-Login: ts468
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/strongswan/default.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/tools/networking/strongswan/default.nix b/pkgs/tools/networking/strongswan/default.nix
index 9f68e5856ba9..784ebb2bb7f7 100644
--- a/pkgs/tools/networking/strongswan/default.nix
+++ b/pkgs/tools/networking/strongswan/default.nix
@@ -1,5 +1,5 @@
 { stdenv, fetchurl, gmp, pkgconfig, python, autoreconfHook
-, curl, trousers, sqlite, iptables, libxml2
+, curl, trousers, sqlite, iptables, libxml2, openresolv
 , enableTNC ? false }:
 
 stdenv.mkDerivation rec {
@@ -22,6 +22,10 @@ stdenv.mkDerivation rec {
     ./updown-path.patch
   ];
 
+  postPatch = ''
+    substituteInPlace src/libcharon/plugins/resolve/resolve_handler.c --replace "/sbin/resolvconf" "${openresolv}/sbin/resolvconf"
+    '';
+
   configureFlags =
     [ "--enable-swanctl" "--enable-cmd"
       "--enable-farp" "--enable-dhcp"
