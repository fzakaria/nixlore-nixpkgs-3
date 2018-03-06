From: =?utf-8?q?Carles_Pag=C3=A8s?= <page@ruiec.cat>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] SDL2_gfx: 1.0.1 -> 1.0.4
Date: Tue, 06 Mar 2018 19:38:38 +0000
Message-ID: <36389.patch.08049f41e45f@nixpkgs.nixlore.dev>
In-Reply-To: <36389@nixpkgs.nixlore.dev>
References: <36389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36389/commits/08049f41e45f61073c405f3a7e09a63f50f426c7
X-GitHub-Login: cpages
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Setting myself as maintainer. It was only set to bjg due to an original
copy-paste.
---
 pkgs/development/libraries/SDL2_gfx/default.nix | 11 ++++++-----
 1 file changed, 6 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/libraries/SDL2_gfx/default.nix b/pkgs/development/libraries/SDL2_gfx/default.nix
index a630e9cead8a..ec61b8b45053 100644
--- a/pkgs/development/libraries/SDL2_gfx/default.nix
+++ b/pkgs/development/libraries/SDL2_gfx/default.nix
@@ -1,12 +1,13 @@
 { stdenv, darwin, fetchurl, SDL2 }:
 
 stdenv.mkDerivation rec {
-  name = "SDL2_gfx-${version}";
-  version = "1.0.1";
+  name = "${pname}-${version}";
+  pname = "SDL2_gfx";
+  version = "1.0.4";
 
   src = fetchurl {
-    url = "mirror://sourceforge/sdl2gfx/${name}.tar.gz";
-    sha256 = "16jrijzdp095qf416zvj9gs2fqqn6zkyvlxs5xqybd0ip37cp6yn";
+    url = "http://www.ferzkopp.net/Software/${pname}/${name}.tar.gz";
+    sha256 = "0qk2ax7f7grlxb13ba0ll3zlm8780s7j8fmrhlpxzjgdvldf1q33";
   };
 
   buildInputs = [ SDL2 ]
@@ -38,7 +39,7 @@ stdenv.mkDerivation rec {
     homepage = https://sourceforge.net/projects/sdlgfx/;
     license = licenses.zlib;
 
-    maintainers = with maintainers; [ bjg ];
+    maintainers = with maintainers; [ cpages ];
     platforms = platforms.unix;
   };
 }
