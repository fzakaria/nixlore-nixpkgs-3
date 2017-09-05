From: "John Ericson" <John.Ericson@Obsidian.Systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/20] gnome-vfs: Recategorize dependencies
Date: Tue, 05 Sep 2017 22:37:25 +0000
Message-ID: <29039.patch.7c73ff4e92d9@nixpkgs.nixlore.dev>
In-Reply-To: <29039@nixpkgs.nixlore.dev>
References: <29039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29039/commits/7c73ff4e92d9f49b35775b8ce37e4848ab88c152
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/gnome-2/platform/gnome-vfs/default.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/desktops/gnome-2/platform/gnome-vfs/default.nix b/pkgs/desktops/gnome-2/platform/gnome-vfs/default.nix
index 48523f512b3f..06af8a63200a 100644
--- a/pkgs/desktops/gnome-2/platform/gnome-vfs/default.nix
+++ b/pkgs/desktops/gnome-2/platform/gnome-vfs/default.nix
@@ -12,9 +12,10 @@ stdenv.mkDerivation rec {
 
   outputs = [ "out" "dev" ];
 
+  nativeBuildInputs = [ intltool pkgconfig ];
   buildInputs =
-    [ pkgconfig libxml2 bzip2 openssl dbus_glib fam cdparanoia
-      intltool gnome_mime_data avahi acl
+    [ libxml2 bzip2 openssl dbus_glib fam cdparanoia
+      gnome_mime_data avahi acl
     ];
 
   propagatedBuildInputs = [ GConf glib ];
