From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/9] gnome-settings-daemon48: enable strictDeps and structuredAttrs
Date: Mon, 21 Dec 2026 12:08:38 +0000
Message-ID: <605482.patch.c4a012f80ebb@nixpkgs.nixlore.dev>
In-Reply-To: <605482@nixpkgs.nixlore.dev>
References: <605482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605482/commits/c4a012f80ebb1a318a6486072fb7f7a6987266cd
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: T3 Code (Claude Opus 5.5)
---
 pkgs/by-name/gn/gnome-settings-daemon48/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/gn/gnome-settings-daemon48/package.nix b/pkgs/by-name/gn/gnome-settings-daemon48/package.nix
index 6ab46d33b8bd..de80157cecf1 100644
--- a/pkgs/by-name/gn/gnome-settings-daemon48/package.nix
+++ b/pkgs/by-name/gn/gnome-settings-daemon48/package.nix
@@ -4,6 +4,7 @@
   replaceVars,
   buildPackages,
   fetchurl,
+  bashNonInteractive,
   meson,
   ninja,
   pkg-config,
@@ -64,6 +65,9 @@ stdenv.mkDerivation (finalAttrs: {
     pkg-config
   ];
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [
     meson
     ninja
@@ -80,6 +84,7 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   buildInputs = [
+    bashNonInteractive # Shebang of Xwayland-session.d/00-xrdb
     gtk3
     glib
     gsettings-desktop-schemas
