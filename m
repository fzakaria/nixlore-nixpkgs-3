From: "Voob of Doom" <vod@njk.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 021/100] ncurses: 6.1-20181027 -> 6.1-20190112
Date: Tue, 26 Feb 2019 16:19:03 +0000
Message-ID: <56413.patch.3f69c99c2e85@nixpkgs.nixlore.dev>
In-Reply-To: <56413@nixpkgs.nixlore.dev>
References: <56413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56413/commits/3f69c99c2e8512ba2f38d9674a76db8d2ef4dfd2
X-GitHub-Login: BenSchZA
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

v6.1-20181027 url is 404.

(cherry picked from commit 138720f2f1169384f5958b27b7f0745bef15e7a1)
---
 pkgs/development/libraries/ncurses/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/ncurses/default.nix b/pkgs/development/libraries/ncurses/default.nix
index ab93830cef5d..665729c495cf 100644
--- a/pkgs/development/libraries/ncurses/default.nix
+++ b/pkgs/development/libraries/ncurses/default.nix
@@ -13,7 +13,7 @@
 }:
 
 stdenv.mkDerivation rec {
-  version = "6.1-20181027";
+  version = "6.1-20190112";
   name = "ncurses-${version}" + lib.optionalString (abiVersion == "5") "-abi5-compat";
 
   src = fetchurl {
@@ -21,7 +21,7 @@ stdenv.mkDerivation rec {
       "https://invisible-mirror.net/archives/ncurses/current/ncurses-${version}.tgz"
       "ftp://ftp.invisible-island.net/ncurses/current/ncurses-${version}.tgz"
     ];
-    sha256 = "1xn6wpi22jc61158w4ifq6s1fvilhmsy1in2srn3plk8pm0d4902";
+    sha256 = "10s9r1lci2zym401ddw4w9cb3jmgprjnzpzr08djl3mmr0vpqnx2";
   };
 
   patches = lib.optional (!stdenv.cc.isClang) ./clang.patch;
