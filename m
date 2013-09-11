From: "Dries Van Daele" <dries_van_daele@telenet.be>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update YAP to version 6.2.2
Date: Wed, 11 Sep 2013 17:10:40 +0000
Message-ID: <954.patch.412b97047902@nixpkgs.nixlore.dev>
In-Reply-To: <954@nixpkgs.nixlore.dev>
References: <954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/954/commits/412b970479026d8848ad002ab1fb5f47e2bfdecb
X-GitHub-Login: DriesVanDaele
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/yap/default.nix | 13 ++++++++-----
 1 file changed, 8 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/compilers/yap/default.nix b/pkgs/development/compilers/yap/default.nix
index f9a48468df31..8a00850a03a4 100644
--- a/pkgs/development/compilers/yap/default.nix
+++ b/pkgs/development/compilers/yap/default.nix
@@ -1,13 +1,16 @@
-{ stdenv, fetchurl }:
-        
+{ stdenv, fetchurl, readline }:
+
 stdenv.mkDerivation rec {
-  name = "yap-5.1.1";
+  version = "6.2.2";
+  name = "yap-${version}";
 
   src = fetchurl {
-    url = "mirror://sourceforge/yap/Yap-5.1.1.tar.gz";
-    sha256 = "0bajxmlla9gay4m4l7y7x6qldxzi0jcq2ykgpjk9liky7g5kbnya";
+    url = "http://www.dcc.fc.up.pt/~vsc/Yap/${name}.tar.gz";
+    sha256 = "0l6p0vy667wws64cvwf74ssl6h9gypjzrsl3b2d32hs422186pzi";
   };
 
+  buildInputs = [ readline ];
+
   meta = { 
     description = "Yap Prolog System is a ISO-compatible high-performance Prolog compiler";
     homepage = http://yap.sourceforge.net/;
