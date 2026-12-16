From: "Malte Voos" <git@mal.tc>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] guestfs-tools: 1.52.3 -> 1.56.1
Date: Wed, 16 Dec 2026 13:35:39 +0000
Message-ID: <603203.patch.ef2fa4e5e69c@nixpkgs.nixlore.dev>
In-Reply-To: <603203@nixpkgs.nixlore.dev>
References: <603203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603203/commits/ef2fa4e5e69c58f7e71b49f5a38b6aea64c0988d
X-GitHub-Login: malte-v
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261216133539.cD_B1w3EBrALjj0Wr8BBQrk1pr8ZcYEM6y-OIuiyPJE@z>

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
