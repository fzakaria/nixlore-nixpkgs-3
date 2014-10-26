From: "Bob van der Linden" <bobvanderlinden@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/20] nixos: iso-image: use label "EFIBOOT" for efi.img
Date: Sun, 26 Oct 2014 20:37:26 +0000
Message-ID: <4678.patch.e478354cd4ef@nixpkgs.nixlore.dev>
In-Reply-To: <4678@nixpkgs.nixlore.dev>
References: <4678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4678/commits/e478354cd4effa32b323bf49662417eef563d810
X-GitHub-Login: bobvanderlinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/installer/cd-dvd/iso-image.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/installer/cd-dvd/iso-image.nix b/nixos/modules/installer/cd-dvd/iso-image.nix
index 4beb34c4ffc6..b5ee55c6116d 100644
--- a/nixos/modules/installer/cd-dvd/iso-image.nix
+++ b/nixos/modules/installer/cd-dvd/iso-image.nix
@@ -72,6 +72,7 @@ let
       #Let's hope 15M is enough
       dd bs=2048 count=7680 if=/dev/zero of="$out"
       ${pkgs.dosfstools}/sbin/mkfs.vfat "$out"
+      mlabel -i "$out" ::EFIBOOT
       mcopy -svi "$out" ${efiDir}/* ::
       mmd -i "$out" boot
       mcopy -v -i "$out" \
