From: "David Wronek" <david.wronek@mainlining.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/18] phosh: fix JPEG XL wallpapers
Date: Mon, 14 Dec 2026 21:29:03 +0000
Message-ID: <602501.patch.6b41c9690124@nixpkgs.nixlore.dev>
In-Reply-To: <602501@nixpkgs.nixlore.dev>
References: <602501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602501/commits/6b41c96901248d084456f0cf99bf14983bda16fc
X-GitHub-Login: ungeskriptet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261214212903.NqoBqLkrXAUs_KrEpBLI53Jpo0Q3wNXHKGL9c7o25h4@z>

Fixes the following issue:
```
phosh[1895]: '/run/current-system/sw/share/backgrounds/gnome/blendpills-d.jxl' not found in cache
phosh[1895]: Failed to load background image: Unrecognized image file format
```

Copied from the gnome-shell package.

Signed-off-by: David Wronek <david.wronek@mainlining.org>
---
 pkgs/by-name/ph/phosh/package.nix | 18 ++++++++++++++++++
 1 file changed, 18 insertions(+)

diff --git a/pkgs/by-name/ph/phosh/package.nix b/pkgs/by-name/ph/phosh/package.nix
index 4c1c8d8caac5..1846ee111b0a 100644
--- a/pkgs/by-name/ph/phosh/package.nix
+++ b/pkgs/by-name/ph/phosh/package.nix
@@ -12,6 +12,7 @@
   gi-docgen,
   glib,
   gmobile,
+  gnome,
   gnome-bluetooth,
   gnome-control-center,
   gnome-desktop,
@@ -23,6 +24,8 @@
   libadwaita,
   libgudev,
   libhandy,
+  libjxl,
+  librsvg,
   libsecret,
   libxkbcommon,
   meson,
@@ -44,6 +47,7 @@
   upower,
   wayland,
   wayland-scanner,
+  webp-pixbuf-loader,
   wrapGAppsHook4,
   xvfb-run,
 }:
@@ -158,6 +162,20 @@ stdenv.mkDerivation (finalAttrs: {
     runHook postCheck
   '';
 
+  postInstall = ''
+    # Pull in WebP and JXL support for gnome-backgrounds.
+    # In postInstall to run before gappsWrapperArgsHook.
+    export GDK_PIXBUF_MODULE_FILE="${
+      gnome._gdkPixbufCacheBuilder_DO_NOT_USE {
+        extraLoaders = [
+          libjxl
+          librsvg
+          webp-pixbuf-loader
+        ];
+      }
+    }"
+  '';
+
   # Depends on GSettings schemas in gnome-shell
   preFixup = ''
     gappsWrapperArgs+=(
