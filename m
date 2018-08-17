From: "Demyan Rogozhin" <demyan.rogozhin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] particl-qt: fix darwin build
Date: Fri, 17 Aug 2018 21:32:22 +0000
Message-ID: <45279.patch.c6b83215f60e@nixpkgs.nixlore.dev>
In-Reply-To: <45279@nixpkgs.nixlore.dev>
References: <45279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45279/commits/c6b83215f60e4bb79016c0def69c439d3a49dd44
X-GitHub-Login: demyanrogozhin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/altcoins/default.nix              | 6 +++++-
 pkgs/applications/altcoins/particl/particl-core.nix | 2 ++
 2 files changed, 7 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/altcoins/default.nix b/pkgs/applications/altcoins/default.nix
index 7ae4068915e6..36df47fae00b 100644
--- a/pkgs/applications/altcoins/default.nix
+++ b/pkgs/applications/altcoins/default.nix
@@ -90,5 +90,9 @@ rec {
   parity-ui = callPackage ./parity-ui { };
 
   particl-core = callPackage ./particl/particl-core.nix { boost = boost165; miniupnpc = miniupnpc_2; withGui = false; };
-  particl-qt = libsForQt5.callPackage ./particl/particl-core.nix { boost = boost165; miniupnpc = miniupnpc_2; withGui = true; };
+  particl-qt = libsForQt5.callPackage ./particl/particl-core.nix {
+    inherit (darwin.apple_sdk.frameworks) DiskArbitration;
+    boost = boost165;
+    miniupnpc = miniupnpc_2;
+    withGui = true; };
 }
diff --git a/pkgs/applications/altcoins/particl/particl-core.nix b/pkgs/applications/altcoins/particl/particl-core.nix
index fb5cf73fc3cf..8bf74a7d98d9 100644
--- a/pkgs/applications/altcoins/particl/particl-core.nix
+++ b/pkgs/applications/altcoins/particl/particl-core.nix
@@ -10,6 +10,7 @@
 , zeromq
 , zlib
 , unixtools
+, DiskArbitration ? null
 , qtbase ? null
 , qttools ? null
 , qrencode ? null
@@ -35,6 +36,7 @@ stdenv.mkDerivation rec {
     ++ optionals withGui [ qtbase qttools qrencode protobuf hidapi ];
 
   configureFlags = [ "--with-boost-libdir=${boost.out}/lib" ]
+    ++ optionals stdenv.isDarwin [ DiskArbitration ]
     ++ optionals withGui [
     "--with-gui=qt5"
     "--enable-usbdevice=yes"
