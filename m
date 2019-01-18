From: "Sean Buckley" <sean.bck@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] vmware-horizon-client: Fix missing fonts on non-NixOS installations
Date: Fri, 18 Jan 2019 06:47:41 +0000
Message-ID: <54260.patch.49f8624cd15b@nixpkgs.nixlore.dev>
In-Reply-To: <54260@nixpkgs.nixlore.dev>
References: <54260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54260/commits/49f8624cd15bbb276b646917b5020272c9767324
X-GitHub-Login: buckley310
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/remote/vmware-horizon-client/default.nix        | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/remote/vmware-horizon-client/default.nix b/pkgs/applications/networking/remote/vmware-horizon-client/default.nix
index a91c02830c43..3367c0333e2f 100644
--- a/pkgs/applications/networking/remote/vmware-horizon-client/default.nix
+++ b/pkgs/applications/networking/remote/vmware-horizon-client/default.nix
@@ -1,7 +1,7 @@
 { stdenv, buildFHSUserEnv, fetchurl, makeDesktopItem, libxslt, atk
 , fontconfig, freetype, gdk_pixbuf, glib, gtk2, libudev0-shim, libxml2
 , pango, pixman, libX11, libXext, libXinerama, libXrandr , libXrender
-, libXtst, libXcursor, libXi, libxkbfile , libXScrnSaver, zlib
+, libXtst, libXcursor, libXi, libxkbfile , libXScrnSaver, zlib, liberation_ttf
 }:
 
 let
@@ -87,6 +87,7 @@ in buildFHSUserEnv {
         libxml2
         pango
         pixman
+        liberation_ttf
         libX11
         libXext
         libXinerama
