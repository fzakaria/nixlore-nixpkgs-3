From: "Jens Binkert" <jensbin@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] osmo: 0.2.14 -> 0.4.0
Date: Mon, 08 May 2017 19:36:18 +0000
Message-ID: <25622.patch.78bb7df96720@nixpkgs.nixlore.dev>
In-Reply-To: <25622@nixpkgs.nixlore.dev>
References: <25622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25622/commits/78bb7df96720e14b206b5b139a75351a7b1694e3
X-GitHub-Login: jensbin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/office/osmo/default.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/applications/office/osmo/default.nix b/pkgs/applications/office/osmo/default.nix
index 3209ae0a9c9b..7e254303804b 100644
--- a/pkgs/applications/office/osmo/default.nix
+++ b/pkgs/applications/office/osmo/default.nix
@@ -1,17 +1,17 @@
-{ stdenv, fetchurl, pkgconfig, gtk2, libxml2, gettext, libical, libnotify
-, libarchive, gtkspell2, webkitgtk2, libgringotts }:
+{ stdenv, fetchurl, pkgconfig, gtk3, libxml2, gettext, libical, libnotify
+, libarchive, gtkspell3, webkitgtk, libgringotts, gsettings_desktop_schemas }:
 
 stdenv.mkDerivation rec {
   name = "osmo-${version}";
-  version = "0.2.14";
+  version = "0.4.0-1";
 
   src = fetchurl {
     url = "mirror://sourceforge/osmo-pim/${name}.tar.gz";
-    sha256 = "0vaayrmyiqn010gr11drmhkkg8fkxdmla3gwj9v3zvp5x44kab05";
+    sha256 = "fb454718e071c44bd360ce3e56cb29926cbf44a0d06ec738fa9b40fe3cbf8a33";
   };
 
-  buildInputs = [ pkgconfig gtk2 libxml2 gettext libical libnotify libarchive
-    gtkspell2 webkitgtk2 libgringotts ];
+  buildInputs = [ pkgconfig gtk3 libxml2 gettext libical libnotify libarchive
+    gtkspell3 webkitgtk libgringotts gsettings_desktop_schemas ];
 
   meta = with stdenv.lib; {
     description = "A handy personal organizer";
