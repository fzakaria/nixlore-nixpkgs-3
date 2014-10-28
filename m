From: "Jaka Hudoklin" <jakahudoklin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] tor: optional static builds
Date: Tue, 28 Oct 2014 14:19:22 +0000
Message-ID: <4699.patch.f3f2a542e938@nixpkgs.nixlore.dev>
In-Reply-To: <4699@nixpkgs.nixlore.dev>
References: <4699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4699/commits/f3f2a542e938f6e2ff1664d2167c41e00c986e5d
X-GitHub-Login: offlinehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/tor/default.nix | 16 +++++++++++++---
 1 file changed, 13 insertions(+), 3 deletions(-)

diff --git a/pkgs/tools/security/tor/default.nix b/pkgs/tools/security/tor/default.nix
index 3318d0c1102d..e683bb1da413 100644
--- a/pkgs/tools/security/tor/default.nix
+++ b/pkgs/tools/security/tor/default.nix
@@ -1,4 +1,6 @@
-{ stdenv, fetchurl, libevent, openssl, zlib }:
+{ stdenv, fetchurl, libevent, openssl, zlib, static ? false }:
+
+with stdenv.lib;
 
 stdenv.mkDerivation rec {
   name = "tor-0.2.4.23";
@@ -10,9 +12,17 @@ stdenv.mkDerivation rec {
 
   buildInputs = [ libevent openssl zlib ];
 
-  CFLAGS = "-lgcc_s";
+  CFLAGS = optionalString (!static) "-lgcc_s";
+  NIX_LDFLAGS = optionalString (static) "-ldl";
+
+  configureFlags = optionals static [
+    "--enable-static-tor"
+    "--with-openssl-dir=${openssl.override { static = true; }}"
+    "--with-libevent-dir=${libevent.override {static = true; }}"
+    "--with-zlib-dir=${zlib.override {static = true;}}"
+  ];
 
-  doCheck = true;
+  doCheck = optional (!static) true;
 
   meta = {
     homepage = http://www.torproject.org/;
