From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] almanah: Clean up dependencies
Date: Wed, 23 Dec 2026 05:47:10 +0000
Message-ID: <606285.patch.77add3cfe4de@nixpkgs.nixlore.dev>
In-Reply-To: <606285@nixpkgs.nixlore.dev>
References: <606285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606285/commits/77add3cfe4de1a6c8235b5399908dd3b2b35fe53
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- `evolution` had been used for GSettings schema until 0.12.0: https://gitlab.gnome.org/GNOME/almanah/-/commit/54ccb8255eaf136a853acef4666b561a561654f2
- `python3` had been used for install script until 0.12.4: https://gitlab.gnome.org/GNOME/almanah/-/commit/51fce35faefa99d24a79e8d076d60d489f2065c5
- Add comments to slightly confusing dependencies.
---
 pkgs/by-name/al/almanah/package.nix | 8 ++------
 1 file changed, 2 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/al/almanah/package.nix b/pkgs/by-name/al/almanah/package.nix
index 165129eb4239..eaed84931a75 100644
--- a/pkgs/by-name/al/almanah/package.nix
+++ b/pkgs/by-name/al/almanah/package.nix
@@ -6,7 +6,6 @@
   cairo,
   desktop-file-utils,
   evolution-data-server-gtk4,
-  evolution,
   gcr_4,
   gettext,
   glib,
@@ -20,7 +19,6 @@
   meson,
   ninja,
   pkg-config,
-  python3,
   sqlite,
   wrapGAppsHook3,
 }:
@@ -37,21 +35,19 @@ stdenv.mkDerivation (finalAttrs: {
   nativeBuildInputs = [
     desktop-file-utils
     gettext
-    libxml2
+    libxml2 # for xml-stripblanks
     meson
     ninja
     pkg-config
-    python3
     wrapGAppsHook3
   ];
 
   buildInputs = [
     atk
     cairo
-    evolution-data-server-gtk4
+    evolution-data-server-gtk4 # Only need libedataserver, not libedataserverui but avoid GTK 3 variant in the closure.
     gcr_4
     glib
-    evolution
     gpgme
     gtk3
     gtksourceview4
