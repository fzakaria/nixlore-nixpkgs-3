From: "ob7" <dev@ob7.us>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] Add go-ubiq to altcoins
Date: Sun, 10 Dec 2017 05:34:18 +0000
Message-ID: <32532.patch.7e2482ec44dc@nixpkgs.nixlore.dev>
In-Reply-To: <32532@nixpkgs.nixlore.dev>
References: <32532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32532/commits/7e2482ec44dcba87a4958450909075bcedb1905b
X-GitHub-Login: ob7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/altcoins/default.nix | 1 +
 pkgs/top-level/all-packages.nix        | 1 +
 2 files changed, 2 insertions(+)

diff --git a/pkgs/applications/altcoins/default.nix b/pkgs/applications/altcoins/default.nix
index 0e5ffab01f44..ed317868922c 100644
--- a/pkgs/applications/altcoins/default.nix
+++ b/pkgs/applications/altcoins/default.nix
@@ -33,6 +33,7 @@ rec {
     inherit (darwin.apple_sdk.frameworks) IOKit;
   };
   go-ethereum-classic = callPackage ./go-ethereum-classic { };
+  go-ubiq = callPackage ./go-ubiq.nix { };
 
   litecoin  = callPackage ./litecoin.nix { withGui = true; };
   litecoind = callPackage ./litecoin.nix { withGui = false; };
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 35d24fb185b9..c341b3e63049 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -13921,6 +13921,7 @@ with pkgs;
   libbitcoin-explorer = callPackage ../tools/misc/libbitcoin/libbitcoin-explorer.nix { };
 
   go-ethereum = self.altcoins.go-ethereum;
+  go-ubiq = self.altcoins.go-ubiq;
   ethabi = self.altcoins.ethabi;
   ethrun = self.altcoins.ethrun;
   seth = self.altcoins.seth;
