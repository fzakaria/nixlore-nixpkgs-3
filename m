From: "dnhgff" <dnhgff@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zeal: add xcb-util-keysyms to buildInputs
Date: Tue, 26 May 2015 15:10:10 +0000
Message-ID: <8009.patch.da516baceaee@nixpkgs.nixlore.dev>
In-Reply-To: <8009@nixpkgs.nixlore.dev>
References: <8009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8009/commits/da516baceaee5525b283e28b91c3702f723c0c3b
X-GitHub-Login: itcowed
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/data/documentation/zeal/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/data/documentation/zeal/default.nix b/pkgs/data/documentation/zeal/default.nix
index 7bc1b9fa1fdd..5c1711edd285 100644
--- a/pkgs/data/documentation/zeal/default.nix
+++ b/pkgs/data/documentation/zeal/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, fetchFromGitHub, pkgconfig, qt5, libarchive }:
+{ stdenv, fetchFromGitHub, pkgconfig, qt5, libarchive, xlibs }:
 
 stdenv.mkDerivation rec {
   version = "0.1.1";
@@ -11,7 +11,9 @@ stdenv.mkDerivation rec {
     sha256 = "172wf50fq1l5p8hq1irvpwr7ljxkjaby71afrm82jz3ixl6dg2ii";
   };
 
-  buildInputs = [ pkgconfig qt5.base qt5.webkit qt5.imageformats libarchive ];
+  buildInputs = [
+    xlibs.xcbutilkeysyms pkgconfig qt5.base qt5.webkit qt5.imageformats libarchive
+  ];
 
   configurePhase = ''
     qmake PREFIX=/
