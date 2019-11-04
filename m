From: "Colin L Rice" <colin@daedrum.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sd-image: Add the compressed file path for hydra.
Date: Mon, 04 Nov 2019 00:26:55 +0000
Message-ID: <72751.patch.c861f8083d96@nixpkgs.nixlore.dev>
In-Reply-To: <72751@nixpkgs.nixlore.dev>
References: <72751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72751/commits/c861f8083d96eac4593796e65f8197908ebcbbc1
X-GitHub-Login: c00w
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This makes the nixos on arm user instructions work again.
---
 nixos/modules/installer/cd-dvd/sd-image.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/installer/cd-dvd/sd-image.nix b/nixos/modules/installer/cd-dvd/sd-image.nix
index d510f3b2daf2..7865b767f0b7 100644
--- a/nixos/modules/installer/cd-dvd/sd-image.nix
+++ b/nixos/modules/installer/cd-dvd/sd-image.nix
@@ -140,7 +140,11 @@ in
         export img=$out/sd-image/${config.sdImage.imageName}
 
         echo "${pkgs.stdenv.buildPlatform.system}" > $out/nix-support/system
-        echo "file sd-image $img" >> $out/nix-support/hydra-build-products
+        if test -n "$compressImage"; then
+          echo "file sd-image $img.bz2" >> $out/nix-support/hydra-build-products
+        else
+          echo "file sd-image $img" >> $out/nix-support/hydra-build-products
+        fi
 
         # Gap in front of the first partition, in MiB
         gap=8
