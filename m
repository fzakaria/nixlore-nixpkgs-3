From: =?utf-8?q?J=C3=B6rg_Thalheim?= <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/11] Update nixos/modules/system/boot/loader/systemd-boot/systemd-boot-builder.py
Date: Sun, 13 Jan 2019 23:05:34 +0000
Message-ID: <53901.patch.effbaefe0d8d@nixpkgs.nixlore.dev>
In-Reply-To: <53901@nixpkgs.nixlore.dev>
References: <53901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53901/commits/effbaefe0d8da0776244b081279205e38f591240
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-Authored-By: grahamc <graham@grahamc.com>
---
 .../system/boot/loader/systemd-boot/systemd-boot-builder.py      | 1 -
 1 file changed, 1 deletion(-)

diff --git a/nixos/modules/system/boot/loader/systemd-boot/systemd-boot-builder.py b/nixos/modules/system/boot/loader/systemd-boot/systemd-boot-builder.py
index 4f259517bad0..de73f41d33f2 100644
--- a/nixos/modules/system/boot/loader/systemd-boot/systemd-boot-builder.py
+++ b/nixos/modules/system/boot/loader/systemd-boot/systemd-boot-builder.py
@@ -169,7 +169,6 @@ def write_secureboot_entry(profile, generation, machine_id):
 
         os.rename(entry_tmp, entry_file)
         os.unlink(tmp_path)
-        os.unlink(kernel_param_file)
 
 def sign_path(src, output):
     subprocess.check_call([
