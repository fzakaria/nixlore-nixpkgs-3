From: "William Casarin" <bill@casarin.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] zcash: cleanup
Date: Fri, 28 Oct 2016 07:17:46 +0000
Message-ID: <19944.patch.e05082861a05@nixpkgs.nixlore.dev>
In-Reply-To: <19944@nixpkgs.nixlore.dev>
References: <19944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19944/commits/e05082861a05700ef98eb2486d4714dea54d7211
X-GitHub-Login: jb55
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/altcoins/default.nix       | 7 ++++++-
 pkgs/applications/altcoins/zcash/default.nix | 2 +-
 pkgs/top-level/all-packages.nix              | 9 +--------
 3 files changed, 8 insertions(+), 10 deletions(-)

diff --git a/pkgs/applications/altcoins/default.nix b/pkgs/applications/altcoins/default.nix
index 0d2e656bae2c..b3b6d648b5f9 100644
--- a/pkgs/applications/altcoins/default.nix
+++ b/pkgs/applications/altcoins/default.nix
@@ -1,6 +1,11 @@
-{ callPackage, pkgs }:
+{ callPackage, boost162, openssl_1_1_0, pkgs }:
 
 rec {
+  zcash = callPackage ./zcash {
+    withGui = false;
+    boost = boost162;
+    openssl = openssl_1_1_0;
+  };
 
   bitcoin  = callPackage ./bitcoin.nix { withGui = true; };
   bitcoind = callPackage ./bitcoin.nix { withGui = false; };
diff --git a/pkgs/applications/altcoins/zcash/default.nix b/pkgs/applications/altcoins/zcash/default.nix
index a6a0266e6385..678491ea5fb1 100644
--- a/pkgs/applications/altcoins/zcash/default.nix
+++ b/pkgs/applications/altcoins/zcash/default.nix
@@ -2,7 +2,7 @@
 , zlib, gtest, gmock, miniupnpc, callPackage, gmp, qt4, utillinux, protobuf, qrencode, libevent
 , withGui }:
 
-let snark = callPackage ./snark { };
+let snark = callPackage ./snark { inherit boost openssl; };
 in
 with stdenv.lib;
 stdenv.mkDerivation rec{
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index f3fa25e7ab53..7d5f1afe0e7f 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -12066,14 +12066,7 @@ in
 
   altcoins = recurseIntoAttrs ( callPackage ../applications/altcoins {
     callPackage = newScope { boost = boost155; };
-  } ) // (
-    let callPackage = newScope { boost = boost162; openssl = openssl_1_1_0; };
-    in {
-      zcash = callPackage ../applications/altcoins/zcash {
-        withGui = false;
-        inherit callPackage;
-      };
-    });
+  });
 
   bitcoin = altcoins.bitcoin;
   zcash = altcoins.zcash;
