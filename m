From: "Daniel Brockman" <daniel@brockman.se>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/18] parity: init at 1.3.0
Date: Thu, 11 Aug 2016 19:32:52 +0000
Message-ID: <17670.patch.d2a7382cd966@nixpkgs.nixlore.dev>
In-Reply-To: <17670@nixpkgs.nixlore.dev>
References: <17670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17670/commits/d2a7382cd9664620e50e1d76294b766042c778c6
X-GitHub-Login: dbrock
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/altcoins/default.nix |  2 ++
 pkgs/applications/altcoins/parity.nix  | 22 ++++++++++++++++++++++
 pkgs/top-level/all-packages.nix        |  1 +
 3 files changed, 25 insertions(+)
 create mode 100644 pkgs/applications/altcoins/parity.nix

diff --git a/pkgs/applications/altcoins/default.nix b/pkgs/applications/altcoins/default.nix
index 8e25f01c1bda..08d3a6498d43 100644
--- a/pkgs/applications/altcoins/default.nix
+++ b/pkgs/applications/altcoins/default.nix
@@ -27,6 +27,8 @@ rec {
   namecoin  = callPackage ./namecoin.nix  { inherit namecoind; };
   namecoind = callPackage ./namecoind.nix { };
 
+  parity = callPackage ./parity.nix { };
+
   primecoin  = callPackage ./primecoin.nix { withGui = true; };
   primecoind = callPackage ./primecoin.nix { withGui = false; };
 
diff --git a/pkgs/applications/altcoins/parity.nix b/pkgs/applications/altcoins/parity.nix
new file mode 100644
index 000000000000..b15052f886cb
--- /dev/null
+++ b/pkgs/applications/altcoins/parity.nix
@@ -0,0 +1,22 @@
+{ stdenv, fetchurl, rustPlatform }:
+
+with rustPlatform;
+
+buildRustPackage rec {
+  name = "parity-${version}";
+  version = "1.3.0";
+
+  src = fetchurl {
+    url = "https://github.com/ethcore/parity/archive/v${version}.tar.gz";
+    sha256 = "07n2s29iyjp112shq1mphy1mglb829q3jblk06i6abba234c7dm2";
+  };
+
+  depsSha256 = "0zaldalxpxxmwni93n05rfj6xfpyvbfqhyj01szc74nf3v5q04y6";
+
+  meta = {
+    description = "Fast, light, robust Ethereum implementation";
+    homepage = http://ethcore.io/parity;
+    license = stdenv.lib.licenses.gpl3;
+    inherit version;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index b79c331d8121..4a8a88b97cc3 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -12336,6 +12336,7 @@ in
   bitcoin-xt = self.altcoins.bitcoin-xt;
 
   go-ethereum = self.altcoins.go-ethereum;
+  parity = self.altcoins.parity;
 
   aumix = callPackage ../applications/audio/aumix {
     gtkGUI = false;
