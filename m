From: "repparw" <ubritos@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] ardia-bin: use libx* attribute names, enable structuredAttrs
Date: Mon, 14 Dec 2026 15:49:35 +0000
Message-ID: <602369.patch.29b68c65ef58@nixpkgs.nixlore.dev>
In-Reply-To: <602369@nixpkgs.nixlore.dev>
References: <602369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602369/commits/29b68c65ef58eac03f4eba271aa0da821005307d
X-GitHub-Login: repparw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: T3 Code (Muse Ember 1.1)
---
 pkgs/by-name/ar/ardia-bin/package.nix | 25 +++++++++++++------------
 1 file changed, 13 insertions(+), 12 deletions(-)

diff --git a/pkgs/by-name/ar/ardia-bin/package.nix b/pkgs/by-name/ar/ardia-bin/package.nix
index 42505c87eb4e..d0beb179dafc 100644
--- a/pkgs/by-name/ar/ardia-bin/package.nix
+++ b/pkgs/by-name/ar/ardia-bin/package.nix
@@ -13,12 +13,12 @@
   dbus,
   expat,
   glib,
-  libX11,
-  libXcomposite,
-  libXdamage,
-  libXext,
-  libXfixes,
-  libXrandr,
+  libx11,
+  libxcomposite,
+  libxdamage,
+  libxext,
+  libxfixes,
+  libxrandr,
   libgbm,
   libglvnd,
   libxcb,
@@ -35,6 +35,7 @@ stdenv.mkDerivation (finalAttrs: {
   pname = "ardia-bin";
   version = "0.2.51";
   strictDeps = true;
+  __structuredAttrs = true;
 
   # Linux x86_64 standalone tarball (also published as .deb/.rpm/AppImage).
   # Its lib/ardia/cli/ bundle is the same CLI tarball fetched separately
@@ -71,12 +72,12 @@ stdenv.mkDerivation (finalAttrs: {
     dbus.lib
     expat
     glib
-    libX11
-    libXcomposite
-    libXdamage
-    libXext
-    libXfixes
-    libXrandr
+    libx11
+    libxcomposite
+    libxdamage
+    libxext
+    libxfixes
+    libxrandr
     libgbm
     libxcb
     libxkbcommon
