From: "Alexander Ried" <ried@mytum.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 24/39] gnome3_22.gdm: enable parallel build
Date: Thu, 29 Sep 2016 14:53:07 +0000
Message-ID: <19081.patch.ab7b779cc2d8@nixpkgs.nixlore.dev>
In-Reply-To: <19081@nixpkgs.nixlore.dev>
References: <19081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19081/commits/ab7b779cc2d81b465f47619b5f596faee8f61faf
X-GitHub-Login: groxxda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/gnome-3/3.22/core/gdm/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/desktops/gnome-3/3.22/core/gdm/default.nix b/pkgs/desktops/gnome-3/3.22/core/gdm/default.nix
index 3a440232a48f..34f8a4bc1cca 100644
--- a/pkgs/desktops/gnome-3/3.22/core/gdm/default.nix
+++ b/pkgs/desktops/gnome-3/3.22/core/gdm/default.nix
@@ -21,7 +21,7 @@ stdenv.mkDerivation rec {
                   gobjectIntrospection libX11 gtk
                   libcanberra_gtk3 pam libtool plymouth ];
 
-  #enableParallelBuilding = true; # problems compiling
+  enableParallelBuilding = true;
 
   # Disable Access Control because our X does not support FamilyServerInterpreted yet
   patches = [ #./xserver_path.patch # gdm now uses wayland
