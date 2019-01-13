From: =?utf-8?q?J=C3=B6rg_Thalheim?= <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/11] Update nixos/modules/system/boot/loader/systemd-boot/systemd-boot-builder.py
Date: Sun, 13 Jan 2019 23:05:38 +0000
Message-ID: <53901.patch.5ebbed50183c@nixpkgs.nixlore.dev>
In-Reply-To: <53901@nixpkgs.nixlore.dev>
References: <53901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53901/commits/5ebbed50183ca54bb8f25f2f3a8afcfb56f4907b
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-Authored-By: grahamc <graham@grahamc.com>
---
 .../system/boot/loader/systemd-boot/systemd-boot-builder.py     | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/system/boot/loader/systemd-boot/systemd-boot-builder.py b/nixos/modules/system/boot/loader/systemd-boot/systemd-boot-builder.py
index 8d5ba7629403..6347153d953c 100644
--- a/nixos/modules/system/boot/loader/systemd-boot/systemd-boot-builder.py
+++ b/nixos/modules/system/boot/loader/systemd-boot/systemd-boot-builder.py
@@ -119,7 +119,7 @@ def write_secureboot_entry(profile, generation, machine_id):
     else:
         entry_file = "@efiSysMountPoint@/loader/entries/nixos-generation-%d.conf" % (generation)
         efi_file_relative = "EFI/nixos/nixos-generation-%d.efi" % (generation)
-        efi_file = "@efiSysMountPoint@/%s" % (efi_file_relative)
+    efi_file = "@efiSysMountPoint@/%s" % (efi_file_relative)
 
     with tempfile.TemporaryDirectory() as tmpdir:
         append_initrd_secrets = profile_path(profile, generation, "append-initrd-secrets")
