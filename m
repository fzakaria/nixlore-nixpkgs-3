From: "Marek Mahut" <marek.mahut@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] draftsight: adding harfbuzz depdendency
Date: Fri, 19 Jul 2019 09:32:59 +0000
Message-ID: <65065.patch.64b5de664892@nixpkgs.nixlore.dev>
In-Reply-To: <65065@nixpkgs.nixlore.dev>
References: <65065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65065/commits/64b5de664892fd2240e6a271bfc4c20f1187a929
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/graphics/draftsight/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/graphics/draftsight/default.nix b/pkgs/applications/graphics/draftsight/default.nix
index e22580646c43..0314168431ab 100644
--- a/pkgs/applications/graphics/draftsight/default.nix
+++ b/pkgs/applications/graphics/draftsight/default.nix
@@ -2,7 +2,7 @@
   dbus, alsaLib, cups, fontconfig, glib, icu, libpng12,
   xkeyboard_config, zlib, libxslt, libxml2, sqlite, orc,
   libX11, libXcursor, libXrandr, libxcb, libXi, libSM, libICE,
-  libXrender, libXcomposite }:
+  libXrender, libXcomposite, harfbuzz }:
 
 let version = "2019SP0"; in
 stdenv.mkDerivation {
@@ -74,7 +74,7 @@ stdenv.mkDerivation {
     dbus alsaLib cups.lib fontconfig glib icu libpng12
     xkeyboard_config zlib libxslt libxml2 sqlite orc libX11
     libXcursor libXrandr libxcb libXi libSM libICE libXrender
-    libXcomposite ];
+    libXcomposite harfbuzz ];
 
   meta = with stdenv.lib; {
     description = "2D design & drafting application, meant to be similar to AutoCAD";
