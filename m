From: "Ryan Orendorff" <orendorff@magneticinsight.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] barrier: fix GLib-GIO-ERROR rg.gtk.Settings.FileChooser
Date: Wed, 11 Dec 2019 10:50:11 +0000
Message-ID: <75490.patch.410a38e0b9b7@nixpkgs.nixlore.dev>
In-Reply-To: <75490@nixpkgs.nixlore.dev>
References: <75490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75490/commits/410a38e0b9b78fa44b8bf80fb7bf700228f2fafc
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When you use the Barrier menu item in the GUI to save the configuration, the
program crashes. wrapGAppsHook fixes this issue.

Error was:
GLib-GIO-ERROR **: 19:03:29.155: Settings schema 'org.gtk.Settings.FileChooser' does not contain a key nixos
---
 pkgs/applications/misc/barrier/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/misc/barrier/default.nix b/pkgs/applications/misc/barrier/default.nix
index a4a41dda1325..15b1515c8e37 100644
--- a/pkgs/applications/misc/barrier/default.nix
+++ b/pkgs/applications/misc/barrier/default.nix
@@ -1,5 +1,6 @@
 { stdenv, fetchFromGitHub, cmake, curl, xorg, avahi, qtbase, mkDerivation,
-  openssl, avahiWithLibdnssdCompat ? avahi.override { withLibdnssdCompat = true; }
+  openssl, wrapGAppsHook,
+  avahiWithLibdnssdCompat ? avahi.override { withLibdnssdCompat = true; }
 }:
 
 mkDerivation rec {
@@ -14,6 +15,7 @@ mkDerivation rec {
   };
 
   buildInputs = [ cmake curl xorg.libX11 xorg.libXext xorg.libXtst avahiWithLibdnssdCompat qtbase ];
+  nativeBuildInputs = [ wrapGAppsHook ];
 
   postFixup = ''
     substituteInPlace "$out/share/applications/barrier.desktop" --replace "Exec=barrier" "Exec=$out/bin/barrier"
