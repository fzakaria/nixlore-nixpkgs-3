From: "Anthony Roussel" <anthony@roussel.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] vips: build devdoc on darwin
Date: Sun, 29 Nov 2026 16:23:44 +0000
Message-ID: <595108.patch.2d78df2942a9@nixpkgs.nixlore.dev>
In-Reply-To: <595108@nixpkgs.nixlore.dev>
References: <595108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595108/commits/2d78df2942a9ca1ce4a46ae97602b2f3f5a3ec11
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

gtk-doc used to hang on darwin, but vips has used gi-docgen since 8.17.

The API reference is generated from the GIR data, meson fails with
"API reference requires introspection" when introspection is disabled.
Only build docs and add gobject-introspection when introspection is
enabled. docbook-xsl-nons is no longer used.
---
 pkgs/by-name/vi/vips/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/vi/vips/package.nix b/pkgs/by-name/vi/vips/package.nix
index 7253e8b508ef..848766066dfb 100644
--- a/pkgs/by-name/vi/vips/package.nix
+++ b/pkgs/by-name/vi/vips/package.nix
@@ -4,7 +4,6 @@
   fetchFromGitHub,
 
   # Native build inputs
-  docbook-xsl-nons,
   gi-docgen,
   gobject-introspection,
   meson,
@@ -47,7 +46,7 @@
     lib.meta.availableOn stdenv.hostPlatform gobject-introspection
     && stdenv.hostPlatform.emulatorAvailable buildPackages,
   withDevDoc ?
-    !stdenv.hostPlatform.isDarwin
+    withIntrospection
     && !stdenv.hostPlatform.isFreeBSD
     && !(stdenv.hostPlatform.isRiscV && stdenv.hostPlatform.isLinux),
 
@@ -91,12 +90,13 @@ stdenv.mkDerivation (finalAttrs: {
   strictDeps = true;
 
   nativeBuildInputs = [
-    docbook-xsl-nons
-    gobject-introspection
     meson
     ninja
     pkg-config
   ]
+  ++ lib.optionals withIntrospection [
+    gobject-introspection
+  ]
   ++ lib.optionals withDevDoc [
     gi-docgen
     python3
