From: "Thibaut Robert" <thibaut.robert@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] Apply suggestions from code review
Date: Sat, 14 Sep 2019 10:55:43 +0000
Message-ID: <68780.patch.7799e5a406e3@nixpkgs.nixlore.dev>
In-Reply-To: <68780@nixpkgs.nixlore.dev>
References: <68780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68780/commits/7799e5a406e37ebdcb8d6438b4911069642faad2
X-GitHub-Login: trobert
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/tools/networking/openconnect/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/networking/openconnect/default.nix b/pkgs/tools/networking/openconnect/default.nix
index 3ab83e165a7a..90c7714af27f 100644
--- a/pkgs/tools/networking/openconnect/default.nix
+++ b/pkgs/tools/networking/openconnect/default.nix
@@ -1,4 +1,4 @@
-{ lib, stdenv, fetchurl, pkgconfig, openssl ? null, gnutls ? null, gmp, libxml2, p11-kit, libp11 ? null, stoken, zlib, fetchgit, darwin } :
+{ lib, stdenv, fetchurl, pkg-config, openssl ? null, gnutls ? null, gmp, libxml2, p11-kit, libp11, stoken, zlib, fetchgit, darwin } :
 
 assert (openssl != null) == (gnutls == null);
 assert (openssl != null) -> (libp11 != null);
@@ -31,7 +31,7 @@ in stdenv.mkDerivation rec {
   buildInputs = [ openssl gnutls gmp libxml2 p11-kit stoken zlib ]
     ++ lib.optional stdenv.isDarwin darwin.apple_sdk.frameworks.PCSC
     ++ lib.optional (openssl != null) libp11;
-  nativeBuildInputs = [ pkgconfig ];
+  nativeBuildInputs = [ pkg-config ];
 
   meta = with lib; {
     description = "VPN Client for Cisco's AnyConnect SSL VPN";
