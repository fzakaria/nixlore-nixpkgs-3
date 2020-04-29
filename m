From: "samlich" <1349989+samlich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lutris: add gtk3 and glib
Date: Wed, 29 Apr 2020 02:35:35 +0000
Message-ID: <86281.patch.c20c1f270528@nixpkgs.nixlore.dev>
In-Reply-To: <86281@nixpkgs.nixlore.dev>
References: <86281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86281/commits/c20c1f2705281a51d4905fd60af4ea514ecbb5f3
X-GitHub-Login: samlich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/lutris/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/misc/lutris/default.nix b/pkgs/applications/misc/lutris/default.nix
index 2ff2a82dd4fb..b928f7961a26 100644
--- a/pkgs/applications/misc/lutris/default.nix
+++ b/pkgs/applications/misc/lutris/default.nix
@@ -1,5 +1,5 @@
 { buildPythonApplication, lib, fetchFromGitHub, fetchpatch
-, wrapGAppsHook, gobject-introspection, glib-networking, gnome-desktop, libnotify, libgnome-keyring, pango
+, wrapGAppsHook, gtk3, glib, gobject-introspection, glib-networking, gnome-desktop, libnotify, libgnome-keyring, pango
 , gdk-pixbuf, atk, webkitgtk, gst_all_1
 , dbus-python, evdev, pyyaml, pygobject3, requests, pillow
 , xrandr, pciutils, psmisc, glxinfo, vulkan-tools, xboxdrv, pulseaudio, p7zip, xgamma
@@ -42,9 +42,12 @@ in buildPythonApplication rec {
 
   nativeBuildInputs = [ wrapGAppsHook ];
   buildInputs = [
+    gtk3 glib
     gobject-introspection glib-networking gnome-desktop libnotify libgnome-keyring pango
     gdk-pixbuf atk webkitgtk
   ] ++ gstDeps;
+  # Needed for gtk and glib to run their setup hooks https://nixos.org/nixpkgs/manual/#sec-language-gnome
+  strictDeps = false;
 
   makeWrapperArgs = [
     "--prefix PATH : ${binPath}"
