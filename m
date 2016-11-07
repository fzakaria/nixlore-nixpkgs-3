From: "Kranium Gikos Mendoza" <kranium@gikos.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xdotool: 3.20150503.1 -> 3.20160805.1
Date: Mon, 07 Nov 2016 21:25:27 +0000
Message-ID: <20244.patch.f17e13a0d589@nixpkgs.nixlore.dev>
In-Reply-To: <20244@nixpkgs.nixlore.dev>
References: <20244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20244/commits/f17e13a0d589725efbdda19a9a966e6321f705e4
X-GitHub-Login: womfoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/X11/xdotool/default.nix | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/X11/xdotool/default.nix b/pkgs/tools/X11/xdotool/default.nix
index 4c675a69842c..f69d5d80649b 100644
--- a/pkgs/tools/X11/xdotool/default.nix
+++ b/pkgs/tools/X11/xdotool/default.nix
@@ -2,15 +2,20 @@
 
 stdenv.mkDerivation rec {
   name = "xdotool-${version}";
-  version = "3.20150503.1";
+  version = "3.20160805.1";
+
   src = fetchurl {
     url = "https://github.com/jordansissel/xdotool/releases/download/v${version}/xdotool-${version}.tar.gz";
-    sha256 = "1lcngsw33fy9my21rdiz1gs474bfdqcfxjrnfggbx4aypn1nhcp8";
+    sha256 = "1a6c1zr86zb53352yxv104l76l8x21gfl2bgw6h21iphxpv5zgim";
   };
 
   nativeBuildInputs = [ pkgconfig perl ];
   buildInputs = [ libX11 libXtst xextproto libXi libXinerama libxkbcommon ];
 
+  preBuild = ''
+    mkdir -p $out/lib
+  '';
+
   makeFlags = "PREFIX=$(out)";
 
   meta = {
