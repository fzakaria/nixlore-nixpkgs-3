From: "Daniel Firth" <locallycompact@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] libpcap to 1.8.1 -> 1.9.0
Date: Thu, 29 Nov 2018 08:48:08 +0000
Message-ID: <51216.patch.0ae27419f86c@nixpkgs.nixlore.dev>
In-Reply-To: <51216@nixpkgs.nixlore.dev>
References: <51216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51216/commits/0ae27419f86cf2e684f130d6471775a74a32529f
X-GitHub-Login: locallycompact
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/libraries/libpcap/default.nix | 20 ++-----------------
 1 file changed, 2 insertions(+), 18 deletions(-)

diff --git a/pkgs/development/libraries/libpcap/default.nix b/pkgs/development/libraries/libpcap/default.nix
index 267859cb217c..3c32e8df6edc 100644
--- a/pkgs/development/libraries/libpcap/default.nix
+++ b/pkgs/development/libraries/libpcap/default.nix
@@ -1,11 +1,11 @@
 { stdenv, fetchurl, fetchpatch, flex, bison }:
 
 stdenv.mkDerivation rec {
-  name = "libpcap-1.8.1";
+  name = "libpcap-1.9.0";
 
   src = fetchurl {
     url = "https://www.tcpdump.org/release/${name}.tar.gz";
-    sha256 = "07jlhc66z76dipj4j5v3dig8x6h3k6cb36kmnmpsixf3zmlvqgb7";
+    sha256 = "18sw7nr97gfjr2rg0k82zlcllpy0ymqdknh3a2kf8qaqg100h7m4";
   };
 
   nativeBuildInputs = [ flex bison ];
@@ -27,22 +27,6 @@ stdenv.mkDerivation rec {
     substituteInPlace configure --replace " -arch i386" ""
   '';
 
-  patches = [
-    (fetchpatch {
-      url    = "https://sources.debian.net/data/main/libp/libpcap/1.8.1-3/debian/patches/disable-remote.diff";
-      sha256 = "0dvjax9c0spvq8cdjnkbnm65wlzaml259yragf95kzg611vszfmj";
-    })
-    # See https://github.com/wjt/bustle/commit/f62cf6bfa662af4ae39effbbd4891bc619e3b4e9
-    (fetchpatch {
-      url    = "https://github.com/the-tcpdump-group/libpcap/commit/2be9c29d45fb1fab8e9549342a30c160b7dea3e1.patch";
-      sha256 = "1g8mh942vr0abn48g0bdvi4gmhq1bz0l80276603y7064qhy3wq5";
-    })
-    (fetchpatch {
-      url    = "https://github.com/the-tcpdump-group/libpcap/commit/1a6b088a88886eac782008f37a7219a32b86da45.patch";
-      sha256 = "1n5ylm7ch3i1lh4y2q16b0vabgym8g8mqiqxpqcdkjdn05c1wflr";
-    })
-  ];
-
   preInstall = ''mkdir -p $out/bin'';
 
   meta = with stdenv.lib; {
