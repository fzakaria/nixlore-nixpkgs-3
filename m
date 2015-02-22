From: "Nathaniel Baxter" <nathaniel.baxter@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] wineUpdate: update wine 1.7.37 -> 1.7.38, gecko 2.34 -> 2.36
Date: Sun, 22 Feb 2015 05:56:35 +0000
Message-ID: <6508.patch.ac13cd7255e2@nixpkgs.nixlore.dev>
In-Reply-To: <6508@nixpkgs.nixlore.dev>
References: <6508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6508/commits/ac13cd7255e29d9b8f254b618d48a5f2ff1a2a85
X-GitHub-Login: nathanielbaxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/emulators/wine/unstable.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/misc/emulators/wine/unstable.nix b/pkgs/misc/emulators/wine/unstable.nix
index ec9d7678f5d3..a7b3da80dce4 100644
--- a/pkgs/misc/emulators/wine/unstable.nix
+++ b/pkgs/misc/emulators/wine/unstable.nix
@@ -7,22 +7,22 @@ assert stdenv.isLinux;
 assert stdenv.cc.cc.isGNU or false;
 
 let
-    version = "1.7.37";
+    version = "1.7.38";
     name = "wine-${version}";
 
     src = fetchurl {
       url = "mirror://sourceforge/wine/${name}.tar.bz2";
-      sha256 = "01gk9bm0s1hzfc1lx072g4d7r996mgd53jyrj2mn2pwdpiwyqc37";
+      sha256 = "1h3bsga9qzqkavf9wlv62ldl3a8mz7grr68nxv8vicmnglzfj7lq";
     };
 
     gecko = fetchurl {
-      url = "mirror://sourceforge/wine/wine_gecko-2.34-x86.msi";
-      sha256 = "19www9vbi5b3mxhifwsp24lc3m43zkjawv6bszs6861b62zjcv4m";
+      url = "mirror://sourceforge/wine/wine_gecko-2.36-x86.msi";
+      sha256 = "12hjks32yz9jq4w3xhk3y1dy2g3iakqxd7aldrdj51cqiz75g95g";
     };
 
     gecko64 = fetchurl {
-      url = "mirror://sourceforge/wine/wine_gecko-2.34-x86_64.msi";
-      sha256 = "0w0h3863mc4cijhw0w1k3xml8qp1kv6ivqrzzfiky6ydqhj1nb0g";
+      url = "mirror://sourceforge/wine/wine_gecko-2.36-x86_64.msi";
+      sha256 = "0i7dchrzsda4nqbkhp3rrchk74rc2whn2af1wzda517m9c0886vh";
     };
 
     mono = fetchurl {
