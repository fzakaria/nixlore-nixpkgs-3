From: "mokasin" <mok4sin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Update installation manual
Date: Sun, 20 Oct 2013 12:35:00 +0000
Message-ID: <1098.patch.66f9994dfb78@nixpkgs.nixlore.dev>
In-Reply-To: <1098@nixpkgs.nixlore.dev>
References: <1098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1098/commits/66f9994dfb7867b68adfabeaa0d678da5875ff54
X-GitHub-Login: mokasin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adopt the new way of creating an initial configuration file using

nixos-generate-config
---
 nixos/doc/manual/installation.xml | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/nixos/doc/manual/installation.xml b/nixos/doc/manual/installation.xml
index 3068fa5cb944..c531469e7d5f 100644
--- a/nixos/doc/manual/installation.xml
+++ b/nixos/doc/manual/installation.xml
@@ -100,11 +100,11 @@ $ lvcreate --size 1G --name smalldisk MyVolGroup</screen>
     model: you create or edit a description of the configuration that
     you want to be built and activated, and then NixOS takes care of
     realising that configuration.  The command
-    <command>nixos-option</command> can generate an initial
+    <command>nixos-generate-config</command> can generate an initial
     configuration file for you:
 
 <screen>
-$ nixos-option --install</screen>
+$ nixos-generate-config --root /mnt</screen>
 
     It tries to figure out the kernel modules necessary for mounting
     the root device, as well as various other hardware
@@ -130,7 +130,7 @@ $ nixos-option --install</screen>
     <filename>/mnt</filename>, fix
     <filename>/mnt/etc/nixos/configuration.nix</filename> and rerun
     <filename>nixos-install</filename>.)  In most cases,
-    <command>nixos-option --install</command> will figure out the
+    <command>nixos-generate-config</command> will figure out the
     required modules.</para></note>
 
     <para>Examples of real-world NixOS configuration files can be
@@ -218,7 +218,7 @@ $ fdisk /dev/sda <lineannotation>(or whatever device you want to install on)</li
 $ mkfs.ext4 -L nixos /dev/sda1 <lineannotation>(idem)</lineannotation>
 $ mkswap -L swap /dev/sda2 <lineannotation>(idem)</lineannotation>
 $ mount LABEL=nixos /mnt
-$ nixos-option --install
+$ nixos-generate-config --root /mnt
 $ nano /mnt/etc/nixos/configuration.nix
 <lineannotation>(in particular, set the fileSystems and swapDevices options)</lineannotation>
 $ nixos-install
