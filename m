From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] lightdm_gtk_greeter: correct at-spi-command
Date: Mon, 11 Mar 2019 22:41:19 +0000
Message-ID: <57462.patch.ebb49fd4e260@nixpkgs.nixlore.dev>
In-Reply-To: <57462@nixpkgs.nixlore.dev>
References: <57462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57462/commits/ebb49fd4e2605e1bbdc77a108f93561e06f20f4f
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without manually setting the command with the
flag, it's hardcoded to some FHS path.
---
 pkgs/applications/display-managers/lightdm/gtk-greeter.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/display-managers/lightdm/gtk-greeter.nix b/pkgs/applications/display-managers/lightdm/gtk-greeter.nix
index a3e9554789c7..638c57885290 100644
--- a/pkgs/applications/display-managers/lightdm/gtk-greeter.nix
+++ b/pkgs/applications/display-managers/lightdm/gtk-greeter.nix
@@ -1,7 +1,7 @@
 { stdenv, fetchurl, lightdm, pkgconfig, intltool
 , hicolor-icon-theme, makeWrapper
 , useGTK2 ? false, gtk2, gtk3 # gtk3 seems better supported
-, exo
+, exo, at-spi2-core
 }:
 
 #ToDo: bad icons with gtk2;
@@ -23,9 +23,10 @@ stdenv.mkDerivation rec {
   buildInputs = [ lightdm exo intltool makeWrapper hicolor-icon-theme ]
     ++ (if useGTK2 then [ gtk2 ] else [ gtk3 ]);
 
-  configureFlags = [
+  configureFlagsArray = [
     "--localstatedir=/var"
     "--sysconfdir=/etc"
+    "--enable-at-spi-command=${at-spi2-core}/libexec/at-spi-bus-launcher  --launch-immediately"
   ] ++ stdenv.lib.optional useGTK2 "--with-gtk2";
 
   NIX_CFLAGS_COMPILE = [ "-Wno-error=deprecated-declarations" ];
