From: "Robert Scott" <code@humanleg.org.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dosbox: add patches for CVE-2019-7165 & CVE-2019-12594
Date: Sun, 14 Jul 2019 12:51:13 +0000
Message-ID: <64729.patch.9f66b1baa269@nixpkgs.nixlore.dev>
In-Reply-To: <64729@nixpkgs.nixlore.dev>
References: <64729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64729/commits/9f66b1baa269d681228f101c8a4c6781fa9c05ea
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/emulators/dosbox/default.nix | 16 +++++++++++++++-
 1 file changed, 15 insertions(+), 1 deletion(-)

diff --git a/pkgs/misc/emulators/dosbox/default.nix b/pkgs/misc/emulators/dosbox/default.nix
index 878e98fa1665..61a6b4317c79 100644
--- a/pkgs/misc/emulators/dosbox/default.nix
+++ b/pkgs/misc/emulators/dosbox/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, lib, fetchurl, makeDesktopItem, SDL, SDL_net, SDL_sound, libGLU_combined, libpng }:
+{ stdenv, lib, fetchurl, makeDesktopItem, SDL, SDL_net, SDL_sound, libGLU_combined, libpng, fetchpatch }:
 
 stdenv.mkDerivation rec {
   name = "dosbox-0.74-2";
@@ -8,6 +8,20 @@ stdenv.mkDerivation rec {
     sha256 = "1ksp1b5szi0vy4x55rm3j1y9wq5mlslpy8llpg87rpdyjlsk0xvh";
   };
 
+  patches = [
+    (fetchpatch {
+      name = "cve-2019-7165.patch";
+      url = "https://salsa.debian.org/debian/dosbox/raw/30989a35ee478f8f4bc8e167fccbf92fc77e1519/debian/patches/cve-2019-7165.patch?inline=false";
+      sha256 = "12c2wq6l62x9iggg1hvs82xbdm5g5hirixvbzjpnjmkm8c4h4k38";
+    })
+    (fetchpatch {
+      name = "cve-2019-12594.patch";
+      url = "https://salsa.debian.org/debian/dosbox/raw/30989a35ee478f8f4bc8e167fccbf92fc77e1519/debian/patches/cve-2019-12594.patch?inline=false";
+      excludes = ["configure.in"];
+      sha256 = "1zrv2vnb86gdq9z4irqflzf7lz3r6rc6m46k1hdb8ldl1c88w8jj";
+    })
+  ];
+
   hardeningDisable = [ "format" ];
 
   buildInputs = [ SDL SDL_net SDL_sound libGLU_combined libpng ];
