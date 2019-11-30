From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/12] libinsane: fix using an alias
Date: Sat, 30 Nov 2019 11:59:54 +0000
Message-ID: <74732.patch.5682b246b1de@nixpkgs.nixlore.dev>
In-Reply-To: <74732@nixpkgs.nixlore.dev>
References: <74732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74732/commits/5682b246b1dedfc5084416216feff528ae1a34c9
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/libinsane/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/libinsane/default.nix b/pkgs/development/libraries/libinsane/default.nix
index 79fe614d5edd..95d1186184f2 100644
--- a/pkgs/development/libraries/libinsane/default.nix
+++ b/pkgs/development/libraries/libinsane/default.nix
@@ -9,7 +9,7 @@
 , sane-backends
 , gobject-introspection
 , vala
-, gtk_doc
+, gtk-doc
 , valgrind
 , doxygen
 , cunit
@@ -30,7 +30,7 @@ stdenv.mkDerivation rec {
     sha256 = "1pv5lapxvp1gdhsbxljrn1r1yj9k62n5sydyzasn1rfa33im2dyx";
   };
 
-  nativeBuildInputs = [ meson pkg-config ninja doxygen gtk_doc docbook_xsl gobject-introspection vala ];
+  nativeBuildInputs = [ meson pkg-config ninja doxygen gtk-doc docbook_xsl gobject-introspection vala ];
 
   buildInputs = [ sane-backends glib ];
 
