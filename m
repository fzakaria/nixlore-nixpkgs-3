From: "ZariTen" <zariten0@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wonderbrushed: generate icon cache and drop invalid names
Date: Mon, 21 Dec 2026 05:07:44 +0000
Message-ID: <605344.patch.a54e03609d86@nixpkgs.nixlore.dev>
In-Reply-To: <605344@nixpkgs.nixlore.dev>
References: <605344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605344/commits/a54e03609d8682baa207f64815609c0b3b942bc5
X-GitHub-Login: ZariTen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This fixes a bug on systems with gtk.iconCache enabled because of upstream filenames with spaces, also strips non-icon directories and ships the icon-theme.cache in installPhase like other icon themes and also shrinks the package from 640MB to around 57 MB removing non-needed folders.

Assisted-by: Hermes Agent (deepseek/deepseek-v4.1-flash-1214)
---
 pkgs/by-name/wo/wonderbrushed/package.nix | 21 +++++++++++++++++++--
 1 file changed, 19 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/wo/wonderbrushed/package.nix b/pkgs/by-name/wo/wonderbrushed/package.nix
index e848b182bc70..7dab71d3bf51 100644
--- a/pkgs/by-name/wo/wonderbrushed/package.nix
+++ b/pkgs/by-name/wo/wonderbrushed/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenvNoCC,
   fetchFromGitHub,
+  gtk3,
 }:
 
 stdenvNoCC.mkDerivation (finalAttrs: {
@@ -15,16 +16,32 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     hash = "sha256-E5Wkm2O17PzRxt9oQcNuUpeRINpkCFowmHhT1svWNjo=";
   };
 
+  nativeBuildInputs = [ gtk3 ];
+
   strictDeps = true;
   __structuredAttrs = true;
 
   dontBuild = true;
+  dontDropIconThemeCache = true;
 
   installPhase = ''
     runHook preInstall
 
-    mkdir -p $out/share/icons/Wonderbrushed
-    cp -r * $out/share/icons/Wonderbrushed/
+    theme=$out/share/icons/Wonderbrushed
+    mkdir -p "$theme"
+    cp -r * "$theme/"
+
+    # Drop the upstream design/reference material.
+    rm -rf "$theme/Reference" "$theme/Resources"
+    find "$theme" -type d -name "Original Files" -prune -exec rm -rf {} +
+
+    # gtk-update-icon-cache's validator only accepts printable ASCII names
+    # without spaces. Remove files whose names would make cache generation fail.
+    find "$theme" \( -type f -o -type l \) -print0 | while IFS= read -r -d "" f; do
+      [ -z "$(basename "$f" | LC_ALL=C tr -d "[:graph:]")" ] || rm -f "$f"
+    done
+
+    gtk-update-icon-cache --force "$theme"
 
     runHook postInstall
   '';
