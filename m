From: "Letgamer" <alexstephan005@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] webkitgtk_{4_1,6_0}: remove unused gnutls, add glib-network
Date: Mon, 14 Dec 2026 16:45:59 +0000
Message-ID: <602390.patch.9781fd643e2b@nixpkgs.nixlore.dev>
In-Reply-To: <602390@nixpkgs.nixlore.dev>
References: <602390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602390/commits/9781fd643e2bcdadea68b9bb5db37a96eaf43a04
X-GitHub-Login: Letgamer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/we/webkitgtk_6_0/package.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/we/webkitgtk_6_0/package.nix b/pkgs/by-name/we/webkitgtk_6_0/package.nix
index e248510e3843..3885470d7b5e 100644
--- a/pkgs/by-name/we/webkitgtk_6_0/package.nix
+++ b/pkgs/by-name/we/webkitgtk_6_0/package.nix
@@ -13,7 +13,6 @@
   pkg-config,
   gettext,
   gobject-introspection,
-  gnutls,
   libgcrypt,
   libgpg-error,
   gtk4,
@@ -65,6 +64,8 @@
   libbacktrace,
   systemdLibs,
   xdg-dbus-proxy,
+  glib-networking,
+  wrapGAppsNoGuiHook,
   replaceVars,
   glib,
   unifdef,
@@ -141,6 +142,7 @@ clangStdenv.mkDerivation (finalAttrs: {
     gi-docgen
     glib # for gdbus-codegen
     unifdef
+    wrapGAppsNoGuiHook
   ]
   ++ lib.optionals clangStdenv.hostPlatform.isLinux [
     wayland-scanner
@@ -155,7 +157,7 @@ clangStdenv.mkDerivation (finalAttrs: {
     libavif
     libepoxy
     libjxl
-    gnutls
+    glib-networking
     gst_all_1.gst-plugins-bad
     gst_all_1.gst-plugins-base
     harfbuzzFull
