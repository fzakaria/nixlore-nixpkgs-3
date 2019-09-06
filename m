From: "William Casarin" <jb55@jb55.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] grub: enable copyKernels by default
Date: Fri, 06 Sep 2019 06:32:58 +0000
Message-ID: <68187.patch.0f3523694065@nixpkgs.nixlore.dev>
In-Reply-To: <68187@nixpkgs.nixlore.dev>
References: <68187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68187/commits/0f35236940654d745b032b7be6b80f8558bffd46
X-GitHub-Login: jb55
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When using filesystems such as ZFS, grub tries to directly access the
root drive to get the kernel. NixOS uses lots of hardlinks and grub
can have a problem reading that, resulting in messages such as:

  Error: external pointer tables not supported
  Error: you need to load the kernel first.

To avoid this issue, copy the kernel to /boot by default. This is how
it's done in gummiboot and probably other bootloaders.

Signed-off-by: William Casarin <jb55@jb55.com>
---
 nixos/modules/system/boot/loader/grub/grub.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/system/boot/loader/grub/grub.nix b/nixos/modules/system/boot/loader/grub/grub.nix
index d8f347a54d6c..b7e2d792f85f 100644
--- a/nixos/modules/system/boot/loader/grub/grub.nix
+++ b/nixos/modules/system/boot/loader/grub/grub.nix
@@ -423,7 +423,7 @@ in
       };
 
       copyKernels = mkOption {
-        default = false;
+        default = true;
         type = types.bool;
         description = ''
           Whether the GRUB menu builder should copy kernels and initial
