From: "Michael Stone" <mistone@akamai.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gd: 2.2.2 -> 2.2.3
Date: Fri, 22 Jul 2016 19:41:30 +0000
Message-ID: <17184.patch.19f074a5c3fa@nixpkgs.nixlore.dev>
In-Reply-To: <17184@nixpkgs.nixlore.dev>
References: <17184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17184/commits/19f074a5c3fa5347a61b52d43e344e0292e43d72
X-GitHub-Login: mstone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/gd/default.nix | 10 ++--------
 1 file changed, 2 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/libraries/gd/default.nix b/pkgs/development/libraries/gd/default.nix
index cf0ed7883a06..45055ce0e25c 100644
--- a/pkgs/development/libraries/gd/default.nix
+++ b/pkgs/development/libraries/gd/default.nix
@@ -13,19 +13,13 @@
 
 stdenv.mkDerivation rec {
   name = "gd-${version}";
-  version = "2.2.2";
+  version = "2.2.3";
 
   src = fetchurl {
     url = "https://github.com/libgd/libgd/releases/download/${name}/libgd-${version}.tar.xz";
-    sha256 = "1311g5mva2xlzqv3rjqjc4jjkn5lzls4skvr395h633zw1n7b7s8";
+    sha256 = "0g3xz8jpz1pl2zzmssglrpa9nxiaa7rmcmvgpbrjz8k9cyynqsvl";
   };
 
-  # Address an incompatibility with Darwin's libtool
-  patches = stdenv.lib.optional stdenv.isDarwin (fetchpatch {
-    url = https://github.com/libgd/libgd/commit/502e4cd873c3b37b307b9f450ef827d40916c3d6.patch;
-    sha256 = "0gawr2c4zr6cljnwzhdlxhz2mkbg0r5vzvr79dv6yf6fcj06awfs";
-  });
-
   # -pthread gets passed to clang, causing warnings
   configureFlags = stdenv.lib.optional stdenv.isDarwin "--enable-werror=no";
 
