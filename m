From: "David Wronek" <david.wronek@mainlining.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/11] phosh: add glycin to buildInputs
Date: Mon, 14 Dec 2026 21:29:02 +0000
Message-ID: <602501.patch.b5cc81203643@nixpkgs.nixlore.dev>
In-Reply-To: <602501@nixpkgs.nixlore.dev>
References: <602501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602501/commits/b5cc8120364363135821b3f27327540f6a5b828f
X-GitHub-Login: ungeskriptet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes JPEG XL wallpapers not working:
```
phosh[1895]: '/run/current-system/sw/share/backgrounds/gnome/blendpills-d.jxl' not found in cache
phosh[1895]: Failed to load background image: Unrecognized image file format
```

Signed-off-by: David Wronek <david.wronek@mainlining.org>
---
 pkgs/by-name/ph/phosh/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/ph/phosh/package.nix b/pkgs/by-name/ph/phosh/package.nix
index 4c1c8d8caac5..22e19f2436c0 100644
--- a/pkgs/by-name/ph/phosh/package.nix
+++ b/pkgs/by-name/ph/phosh/package.nix
@@ -11,6 +11,7 @@
   gcr_3,
   gi-docgen,
   glib,
+  glycin-loaders,
   gmobile,
   gnome-bluetooth,
   gnome-control-center,
@@ -21,6 +22,7 @@
   gtk4,
   lib,
   libadwaita,
+  libglycin,
   libgudev,
   libhandy,
   libsecret,
@@ -101,6 +103,7 @@ stdenv.mkDerivation (finalAttrs: {
     evolution-data-server
     feedbackd
     gcr_3
+    glycin-loaders
     gmobile
     gnome-bluetooth
     gnome-control-center
@@ -108,6 +111,7 @@ stdenv.mkDerivation (finalAttrs: {
     gnome-session
     gobject-introspection
     gtk4
+    libglycin
     libgudev
     libhandy
     libsecret
