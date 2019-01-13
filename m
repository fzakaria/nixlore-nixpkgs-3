From: =?utf-8?q?J=C3=B6rg_Thalheim?= <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/11] Update nixos/modules/system/boot/loader/systemd-boot/systemd-boot-builder.py
Date: Sun, 13 Jan 2019 23:05:36 +0000
Message-ID: <53901.patch.3f38c80d7813@nixpkgs.nixlore.dev>
In-Reply-To: <53901@nixpkgs.nixlore.dev>
References: <53901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53901/commits/3f38c80d78135bce4fad4dd7083374ef633d5fb5
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-Authored-By: grahamc <graham@grahamc.com>
---
 .../system/boot/loader/systemd-boot/systemd-boot-builder.py      | 1 -
 1 file changed, 1 deletion(-)

diff --git a/nixos/modules/system/boot/loader/systemd-boot/systemd-boot-builder.py b/nixos/modules/system/boot/loader/systemd-boot/systemd-boot-builder.py
index 454d182af356..2b4d63bdda4c 100644
--- a/nixos/modules/system/boot/loader/systemd-boot/systemd-boot-builder.py
+++ b/nixos/modules/system/boot/loader/systemd-boot/systemd-boot-builder.py
@@ -168,7 +168,6 @@ def write_secureboot_entry(profile, generation, machine_id):
                 fp.write("machine-id %s\n" % machine_id)
 
         os.rename(entry_tmp, entry_file)
-        os.unlink(tmp_path)
 
 def sign_path(src, output):
     subprocess.check_call([
