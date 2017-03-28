From: "koenigmaximilian" <github@koenigmaximilian.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] Add parity package
Date: Tue, 28 Mar 2017 01:02:34 +0000
Message-ID: <24396.patch.97bfdb64c5a8@nixpkgs.nixlore.dev>
In-Reply-To: <24396@nixpkgs.nixlore.dev>
References: <24396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24396/commits/97bfdb64c5a83cccf8c10b91addb4722440044bd
X-GitHub-Login: MDeltaX
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/altcoins/default.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/altcoins/default.nix b/pkgs/applications/altcoins/default.nix
index d304019953ae..229a86550f2c 100644
--- a/pkgs/applications/altcoins/default.nix
+++ b/pkgs/applications/altcoins/default.nix
@@ -13,11 +13,14 @@ rec {
 
   dashpay = callPackage ./dashpay.nix { };
 
+  go-ethereum = callPackage ./go-ethereum.nix { };
+  parity = callPackage ./parity.nix { };
+  ethabi = callPackage ./ethabi.nix { };
+
   dogecoin  = callPackage ./dogecoin.nix { withGui = true; };
   dogecoind = callPackage ./dogecoin.nix { withGui = false; };
 
   freicoin = callPackage ./freicoin.nix { boost = pkgs.boost155; };
-  go-ethereum = callPackage ./go-ethereum.nix { };
 
   litecoin  = callPackage ./litecoin.nix { withGui = true; };
   litecoind = callPackage ./litecoin.nix { withGui = false; };
@@ -28,8 +31,6 @@ rec {
   namecoin  = callPackage ./namecoin.nix  { inherit namecoind; };
   namecoind = callPackage ./namecoind.nix { };
 
-  ethabi = callPackage ./ethabi.nix { };
-
   primecoin  = callPackage ./primecoin.nix { withGui = true; };
   primecoind = callPackage ./primecoin.nix { withGui = false; };
 
