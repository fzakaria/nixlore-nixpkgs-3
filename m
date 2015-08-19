From: "Jeffrey David Johnson" <jefdaj@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] add opt-in bitcoin-xt support
Date: Wed, 19 Aug 2015 15:27:17 +0000
Message-ID: <9344.patch.8e50d80c0086@nixpkgs.nixlore.dev>
In-Reply-To: <9344@nixpkgs.nixlore.dev>
References: <9344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9344/commits/8e50d80c0086db94f829db9912d4da4759a854d6
X-GitHub-Login: jefdaj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/maintainers.nix                    |  1 +
 pkgs/applications/altcoins/bitcoin.nix | 35 ++++++++++++++++++--------
 pkgs/applications/altcoins/default.nix |  3 +++
 3 files changed, 28 insertions(+), 11 deletions(-)

diff --git a/lib/maintainers.nix b/lib/maintainers.nix
index d42d81399cff..db42435301b0 100644
--- a/lib/maintainers.nix
+++ b/lib/maintainers.nix
@@ -121,6 +121,7 @@
   jagajaga = "Arseniy Seroka <ars.seroka@gmail.com>";
   jb55 = "William Casarin <bill@casarin.me>";
   jcumming = "Jack Cummings <jack@mudshark.org>";
+  jefdaj = "Jeffrey David Johnson <jefdaj@gmail.com>";
   jfb = "James Felix Black <james@yamtime.com>";
   jgeerds = "Jascha Geerds <jg@ekby.de>";
   jirkamarsik = "Jirka Marsik <jiri.marsik89@gmail.com>";
diff --git a/pkgs/applications/altcoins/bitcoin.nix b/pkgs/applications/altcoins/bitcoin.nix
index bdd0335fe3b5..8fe9d40e06b8 100644
--- a/pkgs/applications/altcoins/bitcoin.nix
+++ b/pkgs/applications/altcoins/bitcoin.nix
@@ -1,24 +1,35 @@
 { stdenv, fetchurl, pkgconfig, autoreconfHook, openssl, db48, boost
-, zlib, miniupnpc, qt4, utillinux, protobuf, qrencode
-, withGui }:
+, zlib, miniupnpc, qt4, utillinux, protobuf, qrencode, curl ? null
+, withGui, withXT ? false }:
+
+assert withXT -> curl != null;
 
 with stdenv.lib;
 stdenv.mkDerivation rec{
 
-  name = "bitcoin" + (toString (optional (!withGui) "d")) + "-" + version;
-  core_version = "0.11.0";
-  version = core_version;
+  name = "bitcoin" + (toString (optional (!withGui) "d"))
+                   + (toString (optional (withXT) "-xt")) + "-" + version;
+  version = if withXT then xt_version else core_version;
+  src     = if withXT then xt_src     else core_src;
 
-  src = fetchurl {
-    urls = [ "https://bitcoin.org/bin/bitcoin-core-${core_version}/bitcoin-${version}.tar.gz"
-             "mirror://sourceforge/bitcoin/Bitcoin/bitcoin-${core_version}/bitcoin-${version}.tar.gz"
+  core_version = "0.11.0";
+  core_src = fetchurl {
+    urls = [ "https://bitcoin.org/bin/bitcoin-core-${core_version}/bitcoin-${core_version}.tar.gz"
+             "mirror://sourceforge/bitcoin/Bitcoin/bitcoin-${core_version}/bitcoin-${core_version}.tar.gz"
            ];
     sha256 = "51ba1756addfa71567559e3f22331c1d908a63571891287689fff7113035d09f";
   };
 
+  xt_version = "0.11A";
+  xt_src = fetchurl {
+    url = "https://github.com/bitcoinxt/bitcoinxt/archive/v${xt_version}.tar.gz";
+    sha256 = "129cbqf6bln6rhdk70c6nfwdjk6afvsaaw4xdyp0pnfand8idz7n";
+  };
+
   buildInputs = [ pkgconfig autoreconfHook openssl db48 boost zlib
                   miniupnpc utillinux protobuf ]
-                  ++ optionals withGui [ qt4 qrencode ];
+                  ++ optionals withGui [ qt4 qrencode ]
+                  ++ optionals withXT  [ curl ];
 
   configureFlags = [ "--with-boost-libdir=${boost.lib}/lib" ]
                      ++ optionals withGui [ "--with-gui=qt4" ];
@@ -31,8 +42,10 @@ stdenv.mkDerivation rec{
       parties. Users hold the crypto keys to their own money and transact directly
       with each other, with the help of a P2P network to check for double-spending.
     '';
-    homepage = "http://www.bitcoin.org/";
-    maintainers = with maintainers; [ roconnor AndersonTorres ];
+    homepage = if withXT
+      then "http://bitcoinxt.software/"
+      else "http://www.bitcoin.org/";
+    maintainers = with maintainers; [ roconnor AndersonTorres jefdaj ];
     license = licenses.mit;
     platforms = platforms.unix;
   };
diff --git a/pkgs/applications/altcoins/default.nix b/pkgs/applications/altcoins/default.nix
index a49e4dc9f909..774cb4464445 100644
--- a/pkgs/applications/altcoins/default.nix
+++ b/pkgs/applications/altcoins/default.nix
@@ -5,6 +5,9 @@ rec {
   bitcoin  = callPackage ./bitcoin.nix { withGui = true; };
   bitcoind = callPackage ./bitcoin.nix { withGui = false; };
 
+  bitcoin-xt  = callPackage ./bitcoin.nix { withGui = true ; withXT = true; };
+  bitcoind-xt = callPackage ./bitcoin.nix { withGui = false; withXT = true; };
+
   darkcoin  = callPackage ./darkcoin.nix { withGui = true; };
   darkcoind = callPackage ./darkcoin.nix { withGui = false; };
 
