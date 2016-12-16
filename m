From: =?utf-8?q?G=C3=A1bor_Lehel?= <glaebhoerl@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] vivaldi: add libxcb to buildInputs, seems to be required now
Date: Fri, 16 Dec 2016 23:09:54 +0000
Message-ID: <21217.patch.9cc0eff1cf21@nixpkgs.nixlore.dev>
In-Reply-To: <21217@nixpkgs.nixlore.dev>
References: <21217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21217/commits/9cc0eff1cf218f737f9ce5a05f099f734a2f7bcc
X-GitHub-Login: glaebhoerl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/browsers/vivaldi/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/browsers/vivaldi/default.nix b/pkgs/applications/networking/browsers/vivaldi/default.nix
index 24aa94b04739..0531a58f0a23 100644
--- a/pkgs/applications/networking/browsers/vivaldi/default.nix
+++ b/pkgs/applications/networking/browsers/vivaldi/default.nix
@@ -37,7 +37,7 @@ in stdenv.mkDerivation rec {
   '';
 
   buildInputs =
-    [ stdenv.cc.cc stdenv.cc.libc zlib libX11 libXt libXext libSM libICE
+    [ stdenv.cc.cc stdenv.cc.libc zlib libX11 libXt libXext libSM libICE libxcb
       libXi libXft libXcursor libXfixes libXScrnSaver libXcomposite libXdamage libXtst libXrandr
       atk alsaLib dbus_libs cups gtk2 gdk_pixbuf libexif ffmpeg systemd
       freetype fontconfig libXrender libuuid expat glib nss nspr
