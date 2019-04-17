From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gnome3.grilo-plugins: add dependencies
Date: Wed, 17 Apr 2019 20:11:44 +0000
Message-ID: <59793.patch.121dce6fff42@nixpkgs.nixlore.dev>
In-Reply-To: <59793@nixpkgs.nixlore.dev>
References: <59793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59793/commits/121dce6fff42f41b9cb55dde54afc2e1ca51d195
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add libsoup dependency which is required by libgdata dependency of YouTube plug-in
and also by Dleyna plug-in, and which was removed during previous clean-up.

Also add dependencies for lua-factory plug-in which is enabled by default by master.

Partially fixes: https://github.com/NixOS/nixpkgs/issues/59792
---
 pkgs/desktops/gnome-3/core/grilo-plugins/default.nix | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/pkgs/desktops/gnome-3/core/grilo-plugins/default.nix b/pkgs/desktops/gnome-3/core/grilo-plugins/default.nix
index aabb461fd9b6..2e8c3c4a0030 100644
--- a/pkgs/desktops/gnome-3/core/grilo-plugins/default.nix
+++ b/pkgs/desktops/gnome-3/core/grilo-plugins/default.nix
@@ -4,11 +4,14 @@
 , ninja
 , pkgconfig
 , gettext
+, gperf
 , sqlite
 , librest
+, libarchive
+, libsoup
 , gnome3
 , libxml2
-, lua5
+, lua5_3
 , liboauth
 , libgdata
 , libmediaart
@@ -38,18 +41,21 @@ stdenv.mkDerivation rec {
     pkgconfig
     gettext
     itstool
+    gperf # for lua-factory
   ];
 
   buildInputs = [
     grilo
     libxml2
     libgdata
-    lua5
+    lua5_3
     liboauth
     sqlite
     gnome-online-accounts
     totem-pl-parser
     librest
+    libarchive
+    libsoup
     gmime
     json-glib
     avahi
