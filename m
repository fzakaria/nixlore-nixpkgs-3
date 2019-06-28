From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] gnome3.gnome-control-center: Add mutter to dependencies
Date: Fri, 28 Jun 2019 22:05:29 +0000
Message-ID: <63908.patch.cb716d3cb9af@nixpkgs.nixlore.dev>
In-Reply-To: <63908@nixpkgs.nixlore.dev>
References: <63908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63908/commits/cb716d3cb9af78f5bdaba117f25a1c0bfba23c73
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

make the gschemas available.

(cherry picked from commit fc4cc85bf8f725c59222f82dbe65e031774fc0cb)
---
 pkgs/desktops/gnome-3/core/gnome-control-center/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/desktops/gnome-3/core/gnome-control-center/default.nix b/pkgs/desktops/gnome-3/core/gnome-control-center/default.nix
index 5c325b9b5592..2dd076e4adeb 100644
--- a/pkgs/desktops/gnome-3/core/gnome-control-center/default.nix
+++ b/pkgs/desktops/gnome-3/core/gnome-control-center/default.nix
@@ -34,6 +34,7 @@ in stdenv.mkDerivation rec {
     grilo libpwquality cracklib vino libcanberra-gtk3 libgudev libsecret
     gdk_pixbuf adwaita-icon-theme librsvg clutter clutter-gtk cheese
     networkmanager modemmanager gnome-bluetooth tracker
+    mutter # schemas for the keybindings
   ];
 
   patches = [
