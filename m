From: "Cole Mickens" <cole.mickens@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/grub: only load efi_uga on x86
Date: Tue, 29 Dec 2026 21:10:46 +0000
Message-ID: <609121.patch.e746a189ab2c@nixpkgs.nixlore.dev>
In-Reply-To: <609121@nixpkgs.nixlore.dev>
References: <609121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609121/commits/e746a189ab2cb80242cf30785f001255e6568fa3
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This was found via auditing Aurora Linux and determining this is a pretty
clear bug and easy fix. This module is not built and can't be built for
aarch64-linux.

Assisted-by: Claude Code (Claude Opus 5.6)
---
 nixos/modules/system/boot/loader/grub/install-grub.pl | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/system/boot/loader/grub/install-grub.pl b/nixos/modules/system/boot/loader/grub/install-grub.pl
index f61c91f02db8..7a48ab816eba 100644
--- a/nixos/modules/system/boot/loader/grub/install-grub.pl
+++ b/nixos/modules/system/boot/loader/grub/install-grub.pl
@@ -337,7 +337,10 @@ $conf .= "
     # Setup the graphics stack for bios and efi systems
     if [ \"\${grub_platform}\" = \"efi\" ]; then
       insmod efi_gop
-      insmod efi_uga
+      # UGA only exists on x86.
+      if [ \"\${grub_cpu}\" = \"i386\" -o \"\${grub_cpu}\" = \"x86_64\" ]; then
+        insmod efi_uga
+      fi
     else
       insmod vbe
     fi
