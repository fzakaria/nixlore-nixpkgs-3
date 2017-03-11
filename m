From: "butterflya" <rtdvrs+butterflya@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] evolution:configure script refers to /usr/bin/file
Date: Sat, 11 Mar 2017 16:28:28 +0000
Message-ID: <23757.patch.7fccbefca4e7@nixpkgs.nixlore.dev>
In-Reply-To: <23757@nixpkgs.nixlore.dev>
References: <23757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23757/commits/7fccbefca4e752f6fbd23e5e96c78be1caf54cbb
X-GitHub-Login: butterflya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Replace /usr/bin/file with "${file}/bin/file"
---
 pkgs/desktops/gnome-3/3.22/apps/evolution/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/desktops/gnome-3/3.22/apps/evolution/default.nix b/pkgs/desktops/gnome-3/3.22/apps/evolution/default.nix
index 87a014f8f74e..0bf97e180a12 100644
--- a/pkgs/desktops/gnome-3/3.22/apps/evolution/default.nix
+++ b/pkgs/desktops/gnome-3/3.22/apps/evolution/default.nix
@@ -15,6 +15,10 @@ in stdenv.mkDerivation rec {
                             gnome3.evolution_data_server ];
 
   propagatedBuildInputs = [ gnome3.gtkhtml ];
+  
+  postPatch = ''
+    substituteInPlace ./configure --replace "/usr/bin/file" "${file}/bin/file" 
+  '';
 
   buildInputs = [ gtk3 glib intltool itstool libxml2 libtool
                   gdk_pixbuf gnome3.defaultIconTheme librsvg db icu
