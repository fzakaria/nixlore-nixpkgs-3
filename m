From: "Alexander Tsamutali" <astsmtl@yandex.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] virt-manager: depends on gtksourceview4, gst-plugins-{base,good}
Date: Thu, 11 Jul 2019 10:37:29 +0000
Message-ID: <64618.patch.415d87addf5f@nixpkgs.nixlore.dev>
In-Reply-To: <64618@nixpkgs.nixlore.dev>
References: <64618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64618/commits/415d87addf5fa011eb6978d680c2d025a3c3043b
X-GitHub-Login: astsmtl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/virtualization/virt-manager/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/virtualization/virt-manager/default.nix b/pkgs/applications/virtualization/virt-manager/default.nix
index 392517e3ab26..8a266c976417 100644
--- a/pkgs/applications/virtualization/virt-manager/default.nix
+++ b/pkgs/applications/virtualization/virt-manager/default.nix
@@ -2,7 +2,7 @@
 , wrapGAppsHook, gtk-vnc, vte, avahi, dconf
 , gobject-introspection, libvirt-glib, system-libvirt
 , gsettings-desktop-schemas, glib, libosinfo, gnome3, gtk3
-, spiceSupport ? true, spice-gtk ? null
+, gtksourceview4, spiceSupport ? true, spice-gtk ? null
 , cpio, e2fsprogs, findutils, gzip
 }:
 
@@ -25,7 +25,7 @@ python3Packages.buildPythonApplication rec {
 
   buildInputs = [
     libvirt-glib vte dconf gtk-vnc gnome3.adwaita-icon-theme avahi
-    gsettings-desktop-schemas libosinfo gtk3
+    gsettings-desktop-schemas libosinfo gtk3 gtksourceview4
     gobject-introspection # Temporary fix, see https://github.com/NixOS/nixpkgs/issues/56943
   ] ++ optional spiceSupport spice-gtk;
 
