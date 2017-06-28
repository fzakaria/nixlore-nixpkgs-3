From: =?utf-8?q?Lengyel_Bal=C3=A1zs?= <balazs.lengyel@tuwien.ac.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gnome-control-center: fix build
Date: Wed, 28 Jun 2017 14:16:35 +0000
Message-ID: <26930.patch.bac1b121e7b9@nixpkgs.nixlore.dev>
In-Reply-To: <26930@nixpkgs.nixlore.dev>
References: <26930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26930/commits/bac1b121e7b92f368ff7cf169c7148d8d096b1c5
X-GitHub-Login: ikervagyok
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

cracklib was missing in buildInputs
---
 .../desktops/gnome-3/3.22/core/gnome-control-center/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/desktops/gnome-3/3.22/core/gnome-control-center/default.nix b/pkgs/desktops/gnome-3/3.22/core/gnome-control-center/default.nix
index 726f47d0cde6..7c3504a65e8e 100644
--- a/pkgs/desktops/gnome-3/3.22/core/gnome-control-center/default.nix
+++ b/pkgs/desktops/gnome-3/3.22/core/gnome-control-center/default.nix
@@ -27,7 +27,7 @@ stdenv.mkDerivation rec {
       shared_mime_info icu libtool docbook_xsl docbook_xsl_ns gnome3.grilo
       gdk_pixbuf gnome3.defaultIconTheme librsvg clutter clutter_gtk
       gnome3.vino udev libcanberra_gtk3 libgudev
-      networkmanager modemmanager makeWrapper gnome3.gnome-bluetooth grilo tracker ];
+      networkmanager modemmanager makeWrapper gnome3.gnome-bluetooth grilo tracker cracklib ];
 
   preBuild = ''
     substituteInPlace panels/datetime/tz.h --replace "/usr/share/zoneinfo/zone.tab" "${tzdata}/share/zoneinfo/zone.tab"
