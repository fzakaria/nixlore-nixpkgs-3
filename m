From: "Emery Hemingway" <emery@vfemail.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 019/100] qtbitcointrader 1.08.02 -> 1.08.03
Date: Sat, 17 Jan 2015 11:00:26 +0000
Message-ID: <5812.patch.e6ed7e3030eb@nixpkgs.nixlore.dev>
In-Reply-To: <5812@nixpkgs.nixlore.dev>
References: <5812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5812/commits/e6ed7e3030ebaea1e3ba9d903326ede24c8f9127
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/qtbitcointrader/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/misc/qtbitcointrader/default.nix b/pkgs/applications/misc/qtbitcointrader/default.nix
index 8f7fc3b0e261..06a7e3bcd7ec 100644
--- a/pkgs/applications/misc/qtbitcointrader/default.nix
+++ b/pkgs/applications/misc/qtbitcointrader/default.nix
@@ -1,7 +1,7 @@
 { stdenv, fetchFromGitHub, qt }:
 
 let
-  version = "1.08.02";
+  version = "1.08.03";
 in
 stdenv.mkDerivation {
   name = "qtbitcointrader-${version}";
@@ -9,8 +9,8 @@ stdenv.mkDerivation {
   src = fetchFromGitHub {
     owner = "JulyIGHOR";
     repo = "QtBitcoinTrader";
-    rev = "452db3ee9447b8f9e7d63253f834b31394b23d92";
-    sha256 = "1l2a021dy2j4sr4nmq7wn27r2zli9nigwbviqzain3nlyzq9fjpg";
+    rev = "ee30cf158fa8535f2155a387558d3b8994728c28";
+    sha256 = "0kxb0n11agqid0nyqdspfndm03b8l0nl8x4yx2hsrizs6m5z08h4";
   };
 
   buildInputs = [ qt ];
@@ -29,7 +29,7 @@ stdenv.mkDerivation {
     { description = "Secure bitcoin trading client";
       homepage = https://centrabit.com/;
       license = licenses.lgpl3;
-      platforms = platforms.linux;  # arbitrary choice
+      platforms = qt.meta.platforms;
       maintainers = [ maintainers.emery ];
     };
 }
