From: =?utf-8?q?Vladim=C3=ADr_=C4=8Cun=C3=A1t?= <vcunat@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] gnome3.gexiv2: fix build with exiv2-0.27
Date: Sat, 17 Nov 2018 13:48:39 +0000
Message-ID: <50496.patch.f36a2adf824d@nixpkgs.nixlore.dev>
In-Reply-To: <50496@nixpkgs.nixlore.dev>
References: <50496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50496/commits/f36a2adf824d38b971bfd15bab760ea51e83d8cd
X-GitHub-Login: periklis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/gnome-3/misc/gexiv2/default.nix | 12 +++++++++++-
 1 file changed, 11 insertions(+), 1 deletion(-)

diff --git a/pkgs/desktops/gnome-3/misc/gexiv2/default.nix b/pkgs/desktops/gnome-3/misc/gexiv2/default.nix
index d74faf09fb7d..b29db933fb25 100644
--- a/pkgs/desktops/gnome-3/misc/gexiv2/default.nix
+++ b/pkgs/desktops/gnome-3/misc/gexiv2/default.nix
@@ -1,4 +1,6 @@
-{ stdenv, fetchurl, meson, ninja, pkgconfig, exiv2, glib, gnome3, gobject-introspection, vala }:
+{ stdenv, fetchurl, meson, ninja, pkgconfig, exiv2, glib, gnome3, gobject-introspection, vala
+, fetchpatch
+}:
 
 let
   pname = "gexiv2";
@@ -12,6 +14,14 @@ stdenv.mkDerivation rec {
     sha256 = "1vf0zv92p9hybdhn7zx53h3ia53ph97a21xz8rfk877xlr5261l8";
   };
 
+  patches = [
+    (fetchpatch { # should be included in the following release
+      name = "exiv-0.27-includes.diff";
+      url = "https://gitlab.gnome.org/GNOME/gexiv2/commit/d8f96634e1df6.diff";
+      sha256 = "144q23czbmrnfwhyc3s23ri33lf736a1a8mpq1rnmmk4ib1b8qg1";
+    })
+  ];
+
   preConfigure = ''
     patchShebangs .
   '';
