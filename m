From: "Demyan Rogozhin" <demyan.rogozhin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] particl-core: 0.16.1 -> 0.16.2
Date: Fri, 17 Aug 2018 21:32:21 +0000
Message-ID: <45279.patch.bec31a680504@nixpkgs.nixlore.dev>
In-Reply-To: <45279@nixpkgs.nixlore.dev>
References: <45279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45279/commits/bec31a680504e0602a4460ba1dda9a0fc30901c3
X-GitHub-Login: demyanrogozhin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Motivation for change: https://github.com/particl/particl-core/releases/tag/v0.16.2.0
---
 pkgs/applications/altcoins/default.nix        |  3 ++-
 .../altcoins/particl/particl-core.nix         | 23 +++++++++++++------
 pkgs/top-level/all-packages.nix               |  1 +
 3 files changed, 19 insertions(+), 8 deletions(-)

diff --git a/pkgs/applications/altcoins/default.nix b/pkgs/applications/altcoins/default.nix
index f4a49e79f6ad..7ae4068915e6 100644
--- a/pkgs/applications/altcoins/default.nix
+++ b/pkgs/applications/altcoins/default.nix
@@ -89,5 +89,6 @@ rec {
   parity-beta = callPackage ./parity/beta.nix { };
   parity-ui = callPackage ./parity-ui { };
 
-  particl-core = callPackage ./particl/particl-core.nix { boost = boost165; miniupnpc = miniupnpc_2; };
+  particl-core = callPackage ./particl/particl-core.nix { boost = boost165; miniupnpc = miniupnpc_2; withGui = false; };
+  particl-qt = libsForQt5.callPackage ./particl/particl-core.nix { boost = boost165; miniupnpc = miniupnpc_2; withGui = true; };
 }
diff --git a/pkgs/applications/altcoins/particl/particl-core.nix b/pkgs/applications/altcoins/particl/particl-core.nix
index 331e169cf3f3..fb5cf73fc3cf 100644
--- a/pkgs/applications/altcoins/particl/particl-core.nix
+++ b/pkgs/applications/altcoins/particl/particl-core.nix
@@ -10,26 +10,35 @@
 , zeromq
 , zlib
 , unixtools
+, qtbase ? null
+, qttools ? null
+, qrencode ? null
+, protobuf ? null
+, hidapi ? null
+, withGui
 }:
 
 with stdenv.lib;
 
 stdenv.mkDerivation rec {
-  name = "particl-core-${version}";
-  version     = "0.16.1.0";
+  name = "particl-${if withGui then "qt" else "core"}-${version}";
+  version     = "0.16.2.0";
 
   src = fetchurl {
     url = "https://github.com/particl/particl-core/archive/v${version}.tar.gz";
-    sha256 = "0rfqywyrl6cgxn3ba91zsa88ph2yf9d1vn706xpyz19pfb6mjfbg";
+    sha256 = "1d2vvg7avlhsg0rcpd5pbzafnk1w51a2y29xjjkpafi6iqs2l617";
   };
 
   nativeBuildInputs = [ pkgconfig autoreconfHook ];
   buildInputs = [
-    openssl db48 boost zlib miniupnpc libevent zeromq
-    unixtools.hexdump
-  ];
+    openssl db48 boost zlib miniupnpc libevent zeromq unixtools.hexdump ]
+    ++ optionals withGui [ qtbase qttools qrencode protobuf hidapi ];
 
-  configureFlags = [ "--with-boost-libdir=${boost.out}/lib" ];
+  configureFlags = [ "--with-boost-libdir=${boost.out}/lib" ]
+    ++ optionals withGui [
+    "--with-gui=qt5"
+    "--enable-usbdevice=yes"
+    "--with-qt-bindir=${qtbase}/bin:${qttools}/bin:${qtbase.dev}/bin:${qttools.dev}/bin" ];
 
   meta = {
     description = "Privacy-Focused Marketplace & Decentralized Application Platform";
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 82190c5b0174..d29a286ad9b5 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -15307,6 +15307,7 @@ with pkgs;
   stellar-core = self.altcoins.stellar-core;
 
   particl-core = self.altcoins.particl-core;
+  particl-qt = self.altcoins.particl-qt;
 
   aumix = callPackage ../applications/audio/aumix {
     gtkGUI = false;
