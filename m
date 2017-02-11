From: "LXK" <lxk@droidcraft.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] incorporating review notes
Date: Sat, 11 Feb 2017 10:38:18 +0000
Message-ID: <22659.patch.78ef4f055983@nixpkgs.nixlore.dev>
In-Reply-To: <22659@nixpkgs.nixlore.dev>
References: <22659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22659/commits/78ef4f055983a13870133f6722f32ca79b20105d
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/doc/manual/configuration/luks-file-systems.xml | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/doc/manual/configuration/luks-file-systems.xml b/nixos/doc/manual/configuration/luks-file-systems.xml
index 36db428cdd9e..9d3d25dfebb2 100644
--- a/nixos/doc/manual/configuration/luks-file-systems.xml
+++ b/nixos/doc/manual/configuration/luks-file-systems.xml
@@ -37,7 +37,7 @@ boot.initrd.luks.devices.crypted.device = "/dev/disk/by-uuid/3f6b0024-3a44-4fde-
 fileSystems."/".device = "/dev/mapper/crypted";
 </programlisting>
 
-If you are using grub as a boot loader, make sure to add the following configuration option
+Should grub be used as bootloader, if ```boot``` is located on an encrypted partition, it is necessary to add the following grub option:
 <programlisting>boot.loader.grub.enableCryptodisk = true;</programlisting>
 
 </para>
