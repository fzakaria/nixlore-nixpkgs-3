From: =?utf-8?q?Vladim=C3=ADr_=C4=8Cun=C3=A1t?= <vcunat@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] gnome3.anjuta: fix a gschemas crash
Date: Fri, 21 Oct 2016 04:26:18 +0000
Message-ID: <19744.patch.53b13ef6039a@nixpkgs.nixlore.dev>
In-Reply-To: <19744@nixpkgs.nixlore.dev>
References: <19744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19744/commits/53b13ef6039a437369e9029513d94774ec85ddba
X-GitHub-Login: groxxda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Alexander Ried <ried@mytum.de>
---
 pkgs/desktops/gnome-3/3.22/devtools/anjuta/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/desktops/gnome-3/3.22/devtools/anjuta/default.nix b/pkgs/desktops/gnome-3/3.22/devtools/anjuta/default.nix
index af74df4ad13b..3cb62fef6c2f 100644
--- a/pkgs/desktops/gnome-3/3.22/devtools/anjuta/default.nix
+++ b/pkgs/desktops/gnome-3/3.22/devtools/anjuta/default.nix
@@ -7,7 +7,9 @@ stdenv.mkDerivation rec {
   enableParallelBuilding = true;
 
   buildInputs = [ pkgconfig flex bison gtk3 libxml2 gnome3.gjs gnome3.gdl
-    gnome3.libgda gnome3.gtksourceview intltool itstool python makeWrapper ];
+    gnome3.libgda gnome3.gtksourceview intltool itstool python makeWrapper
+    gnome3.gsettings_desktop_schemas
+  ];
 
   preFixup = ''
     wrapProgram $out/bin/anjuta \
