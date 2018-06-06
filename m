From: "Melanie Sigl" <melanie.sigl@fau.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] remmina: 1.2.0-rcgit.24 -> 1.2.0-rcgit.29
Date: Wed, 06 Jun 2018 08:23:39 +0000
Message-ID: <41549.patch.e0e3a640a394@nixpkgs.nixlore.dev>
In-Reply-To: <41549@nixpkgs.nixlore.dev>
References: <41549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41549/commits/e0e3a640a3948d16e43f0b803f0cc8b146961c7c
X-GitHub-Login: melsigl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/remote/remmina/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/networking/remote/remmina/default.nix b/pkgs/applications/networking/remote/remmina/default.nix
index 6d32036def55..8ed6ea9b814a 100644
--- a/pkgs/applications/networking/remote/remmina/default.nix
+++ b/pkgs/applications/networking/remote/remmina/default.nix
@@ -4,13 +4,13 @@
 , pcre, webkitgtk, libdbusmenu-gtk3, libappindicator-gtk3
 , libvncserver, libpthreadstubs, libXdmcp, libxkbcommon
 , libsecret, spice-protocol, spice-gtk, epoxy, at-spi2-core
-, openssl, gsettings-desktop-schemas
+, openssl, gsettings-desktop-schemas, json-glib
 # The themes here are soft dependencies; only icons are missing without them.
 , hicolor-icon-theme, adwaita-icon-theme
 }:
 
 let
-  version = "1.2.0-rcgit.24";
+  version = "1.2.0-rcgit.29";
 
   desktopItem = makeDesktopItem {
     name = "remmina";
@@ -29,13 +29,13 @@ in stdenv.mkDerivation {
     owner  = "FreeRDP";
     repo   = "Remmina";
     rev    = "v${version}";
-    sha256 = "1x7kygl9a5nh7rf2gfrk0wwv23mbw7rrjms402l3zp1w53hrhwmg";
+    sha256 = "1x2b31mb0mk53bg73p5ayqffibwglakmbi1sq44w2l1cd8yp67kv";
   };
 
   nativeBuildInputs = [ pkgconfig ];
   buildInputs = [ cmake wrapGAppsHook gsettings-desktop-schemas
                   glib gtk3 gettext libxkbfile libgnome-keyring libX11
-                  freerdp libssh libgcrypt gnutls
+                  freerdp libssh libgcrypt gnutls json-glib
                   pcre webkitgtk libdbusmenu-gtk3 libappindicator-gtk3
                   libvncserver libpthreadstubs libXdmcp libxkbcommon
                   libsecret spice-protocol spice-gtk epoxy at-spi2-core
