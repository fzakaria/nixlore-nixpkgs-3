From: "winston" <hey@winston.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gnome-podcasts: 25.3 -> 26.0
Date: Sat, 19 Dec 2026 11:55:45 +0000
Message-ID: <604619.patch.291803d85964@nixpkgs.nixlore.dev>
In-Reply-To: <604619@nixpkgs.nixlore.dev>
References: <604619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604619/commits/291803d859641cfafb22140becdb308fe9143209
X-GitHub-Login: nekowinston
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

changelog: https://gitlab.gnome.org/World/podcasts/-/raw/26.0/CHANGELOG.md

diff: https://gitlab.gnome.org/World/podcasts/-/compare/25.3...26.0
---
 pkgs/by-name/gn/gnome-podcasts/package.nix | 14 +++++++++++---
 1 file changed, 11 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/gn/gnome-podcasts/package.nix b/pkgs/by-name/gn/gnome-podcasts/package.nix
index 8db622714de6..1d18955ad9c1 100644
--- a/pkgs/by-name/gn/gnome-podcasts/package.nix
+++ b/pkgs/by-name/gn/gnome-podcasts/package.nix
@@ -13,6 +13,7 @@
   gtk4,
   libadwaita,
   appstream-glib,
+  blueprint-compiler,
   desktop-file-utils,
   dbus,
   openssl,
@@ -25,21 +26,27 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "gnome-podcasts";
-  version = "25.3";
+  version = "26.0";
 
   src = fetchFromGitLab {
     domain = "gitlab.gnome.org";
     owner = "World";
     repo = "podcasts";
     tag = finalAttrs.version;
-    hash = "sha256-SblEHmKB/WZwT3T3vnlB4yJjY9JhftDkO21/yY//BRM=";
+    hash = "sha256-K/1lZSGBBzt0MQRfar/dcxJM9dsHp+kdqvrdFcWFccQ=";
   };
 
   cargoDeps = rustPlatform.fetchCargoVendor {
     inherit (finalAttrs) pname version src;
-    hash = "sha256-Ii5M6W5v5t+qppQNZI1ypHGMM5urUMv7e3Fef3FjfAA=";
+    hash = "sha256-G9Zp01XE/87mgjewtakbVyLF8Azja/qDXF98dicJWSQ=";
   };
 
+  postPatch = ''
+    substituteInPlace ./meson.build --replace-fail \
+      "cargo = find_program('cargo-vendor-filterer', required: true)" \
+      "cargo = find_program('cargo-vendor-filterer', required: false)"
+  '';
+
   nativeBuildInputs = [
     meson
     ninja
@@ -49,6 +56,7 @@ stdenv.mkDerivation (finalAttrs: {
     rustc
     wrapGAppsHook4
     appstream-glib
+    blueprint-compiler
     desktop-file-utils
   ];
 
