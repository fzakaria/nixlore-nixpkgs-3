From: "AndersonTorres" <torres.anderson.85@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libdvdcss: 1.3.0 -> 1.3.99
Date: Thu, 09 Apr 2015 00:35:45 +0000
Message-ID: <7281.patch.ab6f2410de76@nixpkgs.nixlore.dev>
In-Reply-To: <7281@nixpkgs.nixlore.dev>
References: <7281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7281/commits/ab6f2410de76308fec2b999c7fadf247085050b8
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/libdvdcss/default.nix | 12 ++++++++----
 1 file changed, 8 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/libraries/libdvdcss/default.nix b/pkgs/development/libraries/libdvdcss/default.nix
index 8632da12c735..44da21ffb0f4 100644
--- a/pkgs/development/libraries/libdvdcss/default.nix
+++ b/pkgs/development/libraries/libdvdcss/default.nix
@@ -1,15 +1,19 @@
 {stdenv, fetchurl}:
 
-stdenv.mkDerivation {
-  name = "libdvdcss-1.3.0";
+
+with stdenv.lib;
+stdenv.mkDerivation rec{
+  name = "libdvdcss-${version}";
+  version = "1.3.99";
   
   src = fetchurl {
-    url = http://download.videolan.org/pub/libdvdcss/1.3.0/libdvdcss-1.3.0.tar.bz2;
-    sha256 = "158k9zagmbk5bkbz96l6lwhh7xcgfcnzflkr4vblskhcab6llhbw";
+    url = "http://download.videolan.org/pub/libdvdcss/${version}/${name}.tar.bz2";
+    sha256 = "0pawkfyvn2h3yl6ph5spcvqxb4fr4yi4wfkvw2xqqcqv2ywzmc08";
   };
 
   meta = {
     homepage = http://www.videolan.org/developers/libdvdcss.html;
     description = "A library for decrypting DVDs";
+    maintainers = [ maintainers.AndersonTorres ];
   };
 }
