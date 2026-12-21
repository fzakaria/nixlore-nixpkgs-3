From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 9/9] gdm: enable strictDeps and structuredAttrs
Date: Mon, 21 Dec 2026 12:08:39 +0000
Message-ID: <605482.patch.8e708c98a31f@nixpkgs.nixlore.dev>
In-Reply-To: <605482@nixpkgs.nixlore.dev>
References: <605482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605482/commits/8e708c98a31f7a50d8905e52f60415e44708dafc
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: T3 Code (Claude Opus 5.5)
---
 pkgs/by-name/gd/gdm/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/gd/gdm/package.nix b/pkgs/by-name/gd/gdm/package.nix
index 2d7981d6a5a4..37d881966ba4 100644
--- a/pkgs/by-name/gd/gdm/package.nix
+++ b/pkgs/by-name/gd/gdm/package.nix
@@ -4,6 +4,7 @@
   fetchurl,
   fetchpatch,
   replaceVars,
+  bashNonInteractive,
   meson,
   ninja,
   pkg-config,
@@ -65,6 +66,9 @@ stdenv.mkDerivation (finalAttrs: {
     (lib.mesonOption "run-dir" "/run/gdm")
   ];
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [
     dconf
     glib # for glib-compile-schemas
@@ -79,6 +83,7 @@ stdenv.mkDerivation (finalAttrs: {
   buildInputs = [
     accountsservice
     audit
+    bashNonInteractive # Shebang of Xsession
     glib
     json-glib
     keyutils
