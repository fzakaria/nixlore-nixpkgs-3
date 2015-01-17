From: "Tobias Geerinckx-Rice" <tobias.geerinckx.rice@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] netsniff-ng: enable "mausezahn" tool
Date: Sat, 17 Jan 2015 16:12:40 +0000
Message-ID: <5814.patch.5d143fae585a@nixpkgs.nixlore.dev>
In-Reply-To: <5814@nixpkgs.nixlore.dev>
References: <5814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5814/commits/5d143fae585a2198ac5fec9322f22b5ddff8ae25
X-GitHub-Login: nckx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/netsniff-ng/default.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/tools/networking/netsniff-ng/default.nix b/pkgs/tools/networking/netsniff-ng/default.nix
index 1f10e3c94d40..b7d9cada2591 100644
--- a/pkgs/tools/networking/netsniff-ng/default.nix
+++ b/pkgs/tools/networking/netsniff-ng/default.nix
@@ -1,5 +1,6 @@
-{ stdenv, fetchFromGitHub, bison, flex, geoip, libnet, libnetfilter_conntrack, libnl
-, libpcap, liburcu, ncurses, perl, pkgconfig, which, zlib }:
+{ stdenv, fetchFromGitHub, bison, flex, geoip, libcli, libnet
+, libnetfilter_conntrack, libnl, libpcap, liburcu, ncurses, perl, pkgconfig
+, which, zlib }:
 
 stdenv.mkDerivation rec {
   version = "0.5.9-rc4-40-g5107740";
@@ -17,7 +18,7 @@ stdenv.mkDerivation rec {
 
   # FIXME: missing nacl/libcli and a *working* libnetfilter_conntrack
   # The following tools will be missing: curvetun flowtop mausezahn
-  buildInputs = [ bison flex geoip libnet libnl libnetfilter_conntrack
+  buildInputs = [ bison flex geoip libcli libnet libnl libnetfilter_conntrack
     libpcap liburcu ncurses perl pkgconfig which zlib ];
 
   enableParallelBuilding = true;
