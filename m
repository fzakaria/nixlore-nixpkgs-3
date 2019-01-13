From: =?utf-8?q?J=C3=B6rg_Thalheim?= <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/11] Update nixos/modules/system/boot/loader/systemd-boot/systemd-boot-builder.py
Date: Sun, 13 Jan 2019 23:05:33 +0000
Message-ID: <53901.patch.e62012bef94d@nixpkgs.nixlore.dev>
In-Reply-To: <53901@nixpkgs.nixlore.dev>
References: <53901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53901/commits/e62012bef94d2e86adfb6ac30d13e9721d07fdb3
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-Authored-By: grahamc <graham@grahamc.com>
---
 .../system/boot/loader/systemd-boot/systemd-boot-builder.py     | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/system/boot/loader/systemd-boot/systemd-boot-builder.py b/nixos/modules/system/boot/loader/systemd-boot/systemd-boot-builder.py
index cb7b4c5eca89..4f259517bad0 100644
--- a/nixos/modules/system/boot/loader/systemd-boot/systemd-boot-builder.py
+++ b/nixos/modules/system/boot/loader/systemd-boot/systemd-boot-builder.py
@@ -141,7 +141,7 @@ def write_secureboot_entry(profile, generation, machine_id):
         kernel_params = "systemConfig=%s init=%s/init " % (generation_dir, generation_dir)
         with open("%s/kernel-params" % (generation_dir)) as params_file:
             kernel_params = kernel_params + params_file.read()
-        kernel_param_file = "%s.kernel_params.tmp" % (efi_file)
+        kernel_param_file = "%s/kernel_params" % tmpdir
         with open(kernel_param_file, 'w') as f:
             f.write(kernel_params)
 
