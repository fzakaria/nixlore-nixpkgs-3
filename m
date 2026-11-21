From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 034/100] swayfx-unwrapped: disable -Werror
Date: Sat, 21 Nov 2026 12:31:54 +0000
Message-ID: <591265.patch.010a087b2c95@nixpkgs.nixlore.dev>
In-Reply-To: <591265@nixpkgs.nixlore.dev>
References: <591265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591265/commits/010a087b2c958e7e28e418cee860d45d6a04f869
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sw/swayfx-unwrapped/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/sw/swayfx-unwrapped/package.nix b/pkgs/by-name/sw/swayfx-unwrapped/package.nix
index 47138b046048..c32341cbff36 100644
--- a/pkgs/by-name/sw/swayfx-unwrapped/package.nix
+++ b/pkgs/by-name/sw/swayfx-unwrapped/package.nix
@@ -105,7 +105,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   mesonFlags =
     let
-      inherit (lib.strings) mesonEnable mesonOption;
+      inherit (lib.strings) mesonBool mesonEnable mesonOption;
 
       # The "sd-bus-provider" meson option does not include a "none" option,
       # but it is silently ignored iff "-Dtray=disabled".  We use "basu"
@@ -118,6 +118,7 @@ stdenv.mkDerivation (finalAttrs: {
     [
       (mesonOption "sd-bus-provider" sd-bus-provider)
       (mesonEnable "tray" finalAttrs.trayEnabled)
+      (mesonBool "werror" false)
     ];
 
   passthru = {
