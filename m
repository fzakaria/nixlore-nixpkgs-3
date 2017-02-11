From: "lxk" <lxk@droidcraft.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] adding grub option to avoid #21830 to documentation
Date: Sat, 11 Feb 2017 10:38:16 +0000
Message-ID: <22659.patch.56c3a21f9b90@nixpkgs.nixlore.dev>
In-Reply-To: <22659@nixpkgs.nixlore.dev>
References: <22659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22659/commits/56c3a21f9b909b2a1eb69069ae0acd3f548b2fec
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/doc/manual/configuration/luks-file-systems.xml | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/nixos/doc/manual/configuration/luks-file-systems.xml b/nixos/doc/manual/configuration/luks-file-systems.xml
index 2062456703f7..851f12d033e9 100644
--- a/nixos/doc/manual/configuration/luks-file-systems.xml
+++ b/nixos/doc/manual/configuration/luks-file-systems.xml
@@ -37,6 +37,9 @@ boot.initrd.luks.devices.crypted.device = "/dev/disk/by-uuid/3f6b0024-3a44-4fde-
 fileSystems."/".device = "/dev/mapper/crypted";
 </programlisting>
 
+If you are using grub as a boot loader, make sure to add the following configuration option
+<programlisting>boot.grub.enableCryptodisk = true;</programlisting>
+
 </para>
 
 </section>
