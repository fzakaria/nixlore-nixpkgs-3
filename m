From: "Mateusz Kowalczyk" <fuuzetsu@fuuzetsu.co.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] libtorrent: update to 0.13.4
Date: Sun, 15 Jun 2014 23:05:59 +0000
Message-ID: <2956.patch.d97d34398cfb@nixpkgs.nixlore.dev>
In-Reply-To: <2956@nixpkgs.nixlore.dev>
References: <2956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2956/commits/d97d34398cfb45d3a18aa659712f71773bb03ee3
X-GitHub-Login: Fuuzetsu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/p2p/libtorrent/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/tools/networking/p2p/libtorrent/default.nix b/pkgs/tools/networking/p2p/libtorrent/default.nix
index ea376fd2a7bd..132762c3b54f 100644
--- a/pkgs/tools/networking/p2p/libtorrent/default.nix
+++ b/pkgs/tools/networking/p2p/libtorrent/default.nix
@@ -1,17 +1,17 @@
-{ stdenv, fetchurl, pkgconfig, openssl, libsigcxx }:
+{ stdenv, fetchurl, pkgconfig, openssl, libsigcxx, zlib }:
 
 let
-  version = "0.13.3";
+  version = "0.13.4";
 in
 stdenv.mkDerivation {
   name = "libtorrent-${version}";
 
   src = fetchurl {
     url = "http://libtorrent.rakshasa.no/downloads/libtorrent-${version}.tar.gz";
-    sha256 = "0xsnyd1hnfvfq67y5s0ddhj2lhxmfms4djblaa0d1y5phdkpsc9l";
+    sha256 = "0ma910br5vxrfpm4f4w4942lpmhwvqjnnf9h8vpf52fw35qhjkkh";
   };
 
-  buildInputs = [ pkgconfig openssl libsigcxx ];
+  buildInputs = [ pkgconfig openssl libsigcxx zlib ];
 
   meta = {
     homepage = "http://libtorrent.rakshasa.no/";
