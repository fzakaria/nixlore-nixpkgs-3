From: "zraexy" <zraexy@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] grub module: efiInstallAsRemovable description wrap <para> in <note>
Date: Tue, 18 Apr 2017 08:13:21 +0000
Message-ID: <24987.patch.2330d9d0b59b@nixpkgs.nixlore.dev>
In-Reply-To: <24987@nixpkgs.nixlore.dev>
References: <24987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24987/commits/2330d9d0b59be88157918f2d090a0661fe1a4e7e
X-GitHub-Login: zraexy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../modules/system/boot/loader/grub/grub.nix  | 62 ++++++++++---------
 1 file changed, 32 insertions(+), 30 deletions(-)

diff --git a/nixos/modules/system/boot/loader/grub/grub.nix b/nixos/modules/system/boot/loader/grub/grub.nix
index c02956bf8c87..39b875f343fd 100644
--- a/nixos/modules/system/boot/loader/grub/grub.nix
+++ b/nixos/modules/system/boot/loader/grub/grub.nix
@@ -383,36 +383,38 @@ in
         default = false;
         type = types.bool;
         description = ''
-          <para>Whether to invoke <literal>grub-install</literal> with
-          <literal>--removable</literal>.</para>
-
-          <para>Unless you turn this on, GRUB will install itself somewhere in
-          <literal>boot.loader.efi.efiSysMountPoint</literal> (exactly where
-          depends on other config variables). If you've set
-          <literal>boot.loader.efi.canTouchEfiVariables</literal> *AND* you
-          are currently booted in UEFI mode, then GRUB will use
-          <literal>efibootmgr</literal> to modify the boot order in the
-          EFI variables of your firmware to include this location. If you are
-          *not* booted in UEFI mode at the time GRUB is being installed, the
-          NVRAM will not be modified, and your system will not find GRUB at
-          boot time. However, GRUB will still return success so you may miss
-          the warning that gets printed ("<literal>efibootmgr: EFI variables
-          are not supported on this system.</literal>").</para>
-
-          <para>If you turn this feature on, GRUB will install itself in a
-          special location within <literal>efiSysMountPoint</literal> (namely
-          <literal>EFI/boot/boot$arch.efi</literal>) which the firmwares
-          are hardcoded to try first, regardless of NVRAM EFI variables.</para>
-
-          <para>To summarize, turn this on if:
-          <itemizedlist>
-            <listitem><para>You are installing NixOS and want it to boot in UEFI mode,
-            but you are currently booted in legacy mode</para></listitem>
-            <listitem><para>You want to make a drive that will boot regardless of
-            the NVRAM state of the computer (like a USB "removable" drive)</para></listitem>
-            <listitem><para>You simply dislike the idea of depending on NVRAM
-            state to make your drive bootable</para></listitem>
-          </itemizedlist></para>
+          Whether to invoke <literal>grub-install</literal> with
+          <literal>--removable</literal>.
+
+          <note>
+            <para>Unless you turn this on, GRUB will install itself somewhere in
+            <literal>boot.loader.efi.efiSysMountPoint</literal> (exactly where
+            depends on other config variables). If you've set
+            <literal>boot.loader.efi.canTouchEfiVariables</literal> *AND* you
+            are currently booted in UEFI mode, then GRUB will use
+            <literal>efibootmgr</literal> to modify the boot order in the
+            EFI variables of your firmware to include this location. If you are
+            *not* booted in UEFI mode at the time GRUB is being installed, the
+            NVRAM will not be modified, and your system will not find GRUB at
+            boot time. However, GRUB will still return success so you may miss
+            the warning that gets printed ("<literal>efibootmgr: EFI variables
+            are not supported on this system.</literal>").</para>
+
+            <para>If you turn this feature on, GRUB will install itself in a
+            special location within <literal>efiSysMountPoint</literal> (namely
+            <literal>EFI/boot/boot$arch.efi</literal>) which the firmwares
+            are hardcoded to try first, regardless of NVRAM EFI variables.</para>
+
+            <para>To summarize, turn this on if:
+            <itemizedlist>
+              <listitem><para>You are installing NixOS and want it to boot in UEFI mode,
+              but you are currently booted in legacy mode</para></listitem>
+              <listitem><para>You want to make a drive that will boot regardless of
+              the NVRAM state of the computer (like a USB "removable" drive)</para></listitem>
+              <listitem><para>You simply dislike the idea of depending on NVRAM
+              state to make your drive bootable</para></listitem>
+            </itemizedlist></para>
+          </note>
         '';
       };
 
