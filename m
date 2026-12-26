From: "Malte Voos" <git@mal.tc>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/8] guestfs-tools: 1.52.3 -> 1.56.1
Date: Sat, 26 Dec 2026 18:36:56 +0000
Message-ID: <607728.patch.dd925918fdc8@nixpkgs.nixlore.dev>
In-Reply-To: <607728@nixpkgs.nixlore.dev>
References: <607728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607728/commits/dd925918fdc8e965da9cc98290fb7cccfc194c41
X-GitHub-Login: malte-v
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261226183656.QNO3uaCJNrmYl0tVa7rV6i0-pn3L2oGxIMu751sTaFM@z>

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/gu/guestfs-tools/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/gu/guestfs-tools/package.nix b/pkgs/by-name/gu/guestfs-tools/package.nix
index f1354419c178..da9bd3f516a8 100644
--- a/pkgs/by-name/gu/guestfs-tools/package.nix
+++ b/pkgs/by-name/gu/guestfs-tools/package.nix
@@ -12,7 +12,7 @@
   glib,
   gnupg,
   hivex,
-  jansson,
+  json_c,
   libguestfs-with-appliance,
   libosinfo,
   libvirt,
@@ -31,11 +31,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "guestfs-tools";
-  version = "1.52.3";
+  version = "1.56.1";
 
   src = fetchurl {
     url = "https://download.libguestfs.org/guestfs-tools/${lib.versions.majorMinor finalAttrs.version}-stable/guestfs-tools-${finalAttrs.version}.tar.gz";
-    hash = "sha256-0xLCwj6TXU5b+tUewhKE9X0E+FN0MpX6+V+WHFxmiEc=";
+    hash = "sha256-sQ03AmMLn7vrTtTVD6ouiyxXOEO3IlKmDzqZVxFBWQU=";
   };
 
   nativeBuildInputs = [
@@ -65,7 +65,7 @@ stdenv.mkDerivation (finalAttrs: {
     bash-completion
     glib
     hivex
-    jansson
+    json_c
     libguestfs-with-appliance
     libosinfo
     libvirt
