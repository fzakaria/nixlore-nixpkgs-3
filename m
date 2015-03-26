From: "Ryan Mulligan" <ryan@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fix `bind` broken build
Date: Thu, 26 Mar 2015 14:22:15 +0000
Message-ID: <7000.patch.a592fa7aac25@nixpkgs.nixlore.dev>
In-Reply-To: <7000@nixpkgs.nixlore.dev>
References: <7000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7000/commits/a592fa7aac2586ee997ad6e6e3b5f6a1e780ea31
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When building bind with

nix-shell --pure -I nixpkgs=/path-to/nixpkgs -p bind

Configure output:

configure: error: found libjson include but not library.

This patch allows it to build again. I do not know if this is the
correct way to resolve the issue, but it does resolve it on my machine.
---
 pkgs/servers/dns/bind/default.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/dns/bind/default.nix b/pkgs/servers/dns/bind/default.nix
index fbfa2d8d9b7d..519e6bcc16e0 100644
--- a/pkgs/servers/dns/bind/default.nix
+++ b/pkgs/servers/dns/bind/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, fetchurl, openssl, libtool, perl, libxml2 }:
+{ stdenv, fetchurl, openssl, libtool, perl, libxml2, json_c }:
 
 let version = "9.10.2"; in
 
@@ -14,12 +14,13 @@ stdenv.mkDerivation rec {
     sed -i 's/^\t.*run/\t/' Makefile.in
   '';
 
-  buildInputs = [ openssl libtool perl libxml2 ];
+  buildInputs = [ openssl libtool perl libxml2 json_c ];
 
   configureFlags = [
     "--localstatedir=/var"
     "--with-libtool"
     "--with-libxml2=${libxml2}"
+    "--with-libjson=${json_c}"
     "--with-openssl=${openssl}"
     "--without-atf"
     "--without-dlopen"
