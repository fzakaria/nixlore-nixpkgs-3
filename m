From: "Tad Fisher" <tadfisher@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] adapta-gtk-theme: 3.94.0.132 -> 3.95.0.1
Date: Mon, 01 Oct 2018 18:45:54 +0000
Message-ID: <47610.patch.44fd8cc5be35@nixpkgs.nixlore.dev>
In-Reply-To: <47610@nixpkgs.nixlore.dev>
References: <47610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47610/commits/44fd8cc5be35b4ea78341a74bc8c89f2beb89566
X-GitHub-Login: tadfisher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/themes/adapta/default.nix | 45 ++++++++++++++++++++++++-----
 1 file changed, 37 insertions(+), 8 deletions(-)

diff --git a/pkgs/misc/themes/adapta/default.nix b/pkgs/misc/themes/adapta/default.nix
index 37e7af95a910..d6bddefa585a 100644
--- a/pkgs/misc/themes/adapta/default.nix
+++ b/pkgs/misc/themes/adapta/default.nix
@@ -1,14 +1,30 @@
-{ stdenv, fetchFromGitHub, autoreconfHook, pkgconfig, parallel, sassc, inkscape, libxml2, glib, gdk_pixbuf, librsvg, gtk-engine-murrine, gnome3 }:
+{ stdenv, fetchFromGitHub, autoreconfHook, pkgconfig, parallel, sassc, inkscape
+, libxml2, glib, gdk_pixbuf, librsvg, gtk-engine-murrine, gnome3
+, enableGnome ? true
+, enableCinnamon ? true
+, enableFlashback ? true
+, enableXfce ? true
+, enableMate ? true
+, enableOpenbox ? true
+, enableGtkNext ? false
+, enablePlank ? false
+, enableTelegram ? false
+, enableTweetdeck ? false
+, withSelectionColor ? null # Primary color for 'selected-items' (Default: #3F51B5 = Indigo500)
+, withAccentColor ? null # Secondary color for notifications and OSDs (Default: #7986CB = Indigo300)
+, withSuggestionColor ? null # Secondary color for 'suggested' buttons (Default: #673AB7 = DPurple500)
+, withDestructionColor ? null # Tertiary color for 'destructive' buttons (Default: #F44336 = Red500)
+}:
 
 stdenv.mkDerivation rec {
   name = "adapta-gtk-theme-${version}";
-  version = "3.94.0.149";
+  version = "3.95.0.1";
 
   src = fetchFromGitHub {
     owner = "adapta-project";
     repo = "adapta-gtk-theme";
     rev = version;
-    sha256 = "1rb07yv4iz4yp6cnigzy690mw3w6fcf7szlcbbna6wnjaf1rbf2i";
+    sha256 = "0hc3ar55wjg51qf8c7h0nix0lyqs16mk1d4hhxyv102zq4l5fz97";
   };
 
   preferLocalBuild = true;
@@ -33,11 +49,24 @@ stdenv.mkDerivation rec {
 
   postPatch = "patchShebangs .";
 
-  configureFlags = [
-    "--disable-gtk_legacy"
-    "--disable-gtk_next"
-    "--disable-unity"
-  ];
+  configureFlags =
+    let
+      inherit (stdenv.lib) enableFeature optional;
+      withOptional = feat: value: optional (value != null) "--with-${feat}=${value}";
+    in [
+      "--enable-parallel"
+      (enableFeature enableGnome "gnome")
+      (enableFeature enableCinnamon "cinnamon")
+      (enableFeature enableFlashback "flashback")
+      (enableFeature enableXfce "xfce")
+      (enableFeature enableMate "mate")
+      (enableFeature enableOpenbox "openbox")
+      (enableFeature enableGtkNext "gtk_next")
+    ]
+    ++ (withOptional "selection_color" withSelectionColor)
+    ++ (withOptional "accent_color" withAccentColor)
+    ++ (withOptional "suggestion_color" withSuggestionColor)
+    ++ (withOptional "destruction_color" withDestructionColor);
 
   meta = with stdenv.lib; {
     description = "An adaptive Gtk+ theme based on Material Design Guidelines";
