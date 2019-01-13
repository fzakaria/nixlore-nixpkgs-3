From: =?utf-8?q?J=C3=B6rg_Thalheim?= <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/11] Update nixos/modules/system/boot/loader/systemd-boot/systemd-boot-builder.py
Date: Sun, 13 Jan 2019 23:05:37 +0000
Message-ID: <53901.patch.f45ea4df1290@nixpkgs.nixlore.dev>
In-Reply-To: <53901@nixpkgs.nixlore.dev>
References: <53901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53901/commits/f45ea4df1290a49fc26afbddf1e216909abfa0c4
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-Authored-By: grahamc <graham@grahamc.com>
---
 .../system/boot/loader/systemd-boot/systemd-boot-builder.py      | 1 -
 1 file changed, 1 deletion(-)

diff --git a/nixos/modules/system/boot/loader/systemd-boot/systemd-boot-builder.py b/nixos/modules/system/boot/loader/systemd-boot/systemd-boot-builder.py
index 2b4d63bdda4c..8d5ba7629403 100644
--- a/nixos/modules/system/boot/loader/systemd-boot/systemd-boot-builder.py
+++ b/nixos/modules/system/boot/loader/systemd-boot/systemd-boot-builder.py
@@ -116,7 +116,6 @@ def write_secureboot_entry(profile, generation, machine_id):
     if profile:
         entry_file = "@efiSysMountPoint@/loader/entries/nixos-%s-generation-%d.conf" % (profile, generation)
         efi_file_relative = "EFI/nixos/nixos-%s-generation-%d.efi" % (profile, generation)
-        efi_file = "@efiSysMountPoint@/%s" % (efi_file_relative)
     else:
         entry_file = "@efiSysMountPoint@/loader/entries/nixos-generation-%d.conf" % (generation)
         efi_file_relative = "EFI/nixos/nixos-generation-%d.efi" % (generation)
