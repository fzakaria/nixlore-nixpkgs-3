From: =?utf-8?q?J=C3=B6rg_Thalheim?= <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/11] Update nixos/modules/system/boot/loader/systemd-boot/systemd-boot-builder.py
Date: Sun, 13 Jan 2019 23:05:35 +0000
Message-ID: <53901.patch.449a7cdf1e7f@nixpkgs.nixlore.dev>
In-Reply-To: <53901@nixpkgs.nixlore.dev>
References: <53901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53901/commits/449a7cdf1e7f522a65fb8fad3b10c7fc9f5e8d4a
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-Authored-By: grahamc <graham@grahamc.com>
---
 .../system/boot/loader/systemd-boot/systemd-boot-builder.py     | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/system/boot/loader/systemd-boot/systemd-boot-builder.py b/nixos/modules/system/boot/loader/systemd-boot/systemd-boot-builder.py
index de73f41d33f2..454d182af356 100644
--- a/nixos/modules/system/boot/loader/systemd-boot/systemd-boot-builder.py
+++ b/nixos/modules/system/boot/loader/systemd-boot/systemd-boot-builder.py
@@ -136,7 +136,7 @@ def write_secureboot_entry(profile, generation, machine_id):
             initrd = profile_path(profile, generation, "initrd"),
 
         generation_dir = os.readlink(system_dir(profile, generation))
-        tmp_path = "%s.tmp" % (efi_file)
+        tmp_path = "%s/efistub" % (tmpdir)
 
         kernel_params = "systemConfig=%s init=%s/init " % (generation_dir, generation_dir)
         with open("%s/kernel-params" % (generation_dir)) as params_file:
