From: "Chris Forno" <jekor@jekor.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] open-vm-tools: build vmhgfs-fuse
Date: Thu, 02 Feb 2017 07:27:09 +0000
Message-ID: <22364.patch.47757513432d@nixpkgs.nixlore.dev>
In-Reply-To: <22364@nixpkgs.nixlore.dev>
References: <22364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22364/commits/47757513432dac4114edeeb2bc5c20a3305bcaaf
X-GitHub-Login: jekor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/virtualization/open-vm-tools/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/virtualization/open-vm-tools/default.nix b/pkgs/applications/virtualization/open-vm-tools/default.nix
index dd8ddfd0e0b9..84b75de6e902 100644
--- a/pkgs/applications/virtualization/open-vm-tools/default.nix
+++ b/pkgs/applications/virtualization/open-vm-tools/default.nix
@@ -1,7 +1,7 @@
 { stdenv, lib, fetchFromGitHub, makeWrapper, autoreconfHook,
   libmspack, openssl, pam, xercesc, icu, libdnet, procps,
   xlibsWrapper, libXinerama, libXi, libXrender, libXrandr, libXtst,
-  pkgconfig, glib, gtk, gtkmm, iproute, dbus, systemd }:
+  pkgconfig, glib, gtk, gtkmm, iproute, dbus, systemd, fuse }:
 
 let
   majorVersion = "10.0";
@@ -21,7 +21,7 @@ in stdenv.mkDerivation rec {
 
   buildInputs =
     [ autoreconfHook makeWrapper libmspack openssl pam xercesc icu libdnet procps
-      pkgconfig glib gtk gtkmm xlibsWrapper libXinerama libXi libXrender libXrandr libXtst ];
+      pkgconfig glib gtk gtkmm xlibsWrapper libXinerama libXi libXrender libXrandr libXtst fuse ];
 
   postPatch = ''
      sed -i s,-Werror,,g configure.ac
