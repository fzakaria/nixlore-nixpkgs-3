From: =?utf-8?q?Vladim=C3=ADr_=C4=8Cun=C3=A1t?= <vcunat@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 010/100] glib-networking: fix certificate problems
Date: Tue, 29 Mar 2016 14:51:48 +0000
Message-ID: <14301.patch.68768baf5d35@nixpkgs.nixlore.dev>
In-Reply-To: <14301@nixpkgs.nixlore.dev>
References: <14301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14301/commits/68768baf5d358b5ca49d19dde57a761391965db6
X-GitHub-Login: Balletie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

... by upstream patch. Discussed on
https://github.com/NixOS/nixpkgs/issues/12518#issuecomment-173531178
https://bugzilla.redhat.com/show_bug.cgi?id=1284655
---
 pkgs/development/libraries/glib-networking/default.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/glib-networking/default.nix b/pkgs/development/libraries/glib-networking/default.nix
index a17b7a21409b..dec291864a35 100644
--- a/pkgs/development/libraries/glib-networking/default.nix
+++ b/pkgs/development/libraries/glib-networking/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, fetchurl, pkgconfig, glib, intltool, gnutls, libproxy
+{ stdenv, fetchurl, fetchpatch, pkgconfig, glib, intltool, gnutls, libproxy
 , gsettings_desktop_schemas }:
 
 let
@@ -12,6 +12,12 @@ stdenv.mkDerivation rec {
     url = "mirror://gnome/sources/glib-networking/${ver_maj}/${name}.tar.xz";
     sha256 = "8f8a340d3ba99bfdef38b653da929652ea6640e27969d29f7ac51fbbe11a4346";
   };
+  patches = [(fetchpatch {
+    name = "fix-certificates.patch";
+    url = "https://git.gnome.org/browse/glib-networking/patch"
+      + "/?id=44d02b8c57e24f0a796d75b6270ecee265f35f6f";
+    sha256 = "0kfvk4ci786hca794c1c3c8ihh9lgp7qrj887c28ik5ndm4w55i3";
+  })];
 
   configureFlags = "--with-ca-certificates=/etc/ssl/certs/ca-certificates.crt";
 
