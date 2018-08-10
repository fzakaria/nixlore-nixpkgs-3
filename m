From: "Michael Peyton Jones" <me@michaelpj.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] gnome3: add comment about desktop-file-utils
Date: Fri, 10 Aug 2018 10:14:01 +0000
Message-ID: <44866.patch.61a7ef6bfb89@nixpkgs.nixlore.dev>
In-Reply-To: <44866@nixpkgs.nixlore.dev>
References: <44866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44866/commits/61a7ef6bfb891a0a9bc468b60178b6300348419e
X-GitHub-Login: michaelpj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/gnome-3/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/desktops/gnome-3/default.nix b/pkgs/desktops/gnome-3/default.nix
index 15707575e7f3..4ca544194e91 100644
--- a/pkgs/desktops/gnome-3/default.nix
+++ b/pkgs/desktops/gnome-3/default.nix
@@ -11,8 +11,11 @@ lib.makeScope pkgs.newScope (self: with self; {
   maintainers = with pkgs.lib.maintainers; [ lethalman jtojnar ];
 
   corePackages = with gnome3; [
+    # having these utilities on the path makes the system 
+    # path builder update mime entries
     pkgs.desktop-file-utils
-    pkgs.shared-mime-info # for update-mime-database
+    pkgs.shared-mime-info 
+
     glib # for gsettings
     gtk3.out # for gtk-update-icon-cache
     glib-networking gvfs dconf gnome-backgrounds gnome-control-center
