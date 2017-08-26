From: "aszlig" <aszlig@redmoonstudios.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos: Turn boot.kernelParams into an attrset
Date: Sat, 26 Aug 2017 17:09:50 +0000
Message-ID: <28593.patch.6fb98da07578@nixpkgs.nixlore.dev>
In-Reply-To: <28593@nixpkgs.nixlore.dev>
References: <28593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28593/commits/6fb98da075782b2ce17cdd40fff364716699c2f9
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This fixes #28277 and also its subsequent pull request #28392.

The problem with the latter was that it has simply sorted the list of
kernelParams within its apply function by converting it into an attrset
and back to a list. This had the disadvantage, that it's no longer
possible to include store paths in parameter values and it also didn't
allow items to be ordered, which breaks passing arguments to init by
separating them with "--".

In order to address #28277 properly, we turn boot.kernelParams into an
attribute set in addition with a coercedTo type for backwards-
compatibility with the list of strings that we had so far.

Being an attrset this allows us to deduplicate and sort the kernel
parameters in a more meaningful way and gives us an error whenever a
value is defined twice as well as an option to use priorities to
override existing values.

For example if we want to set console=tty0 while already defined in
another module, we can simply do so like this:

{ lib, ... }: {
  boot.kernelParams.console = lib.mkForce "tty0";
}

To support passing arguments to init we now have another option called
boot.initArgs, which will be unordered to support custom init systems
and also added to the kernel parameters separated by "--".

Signed-off-by: aszlig <aszlig@redmoonstudios.org>
Cc: @volth, @edolstra
Fixes: #28277
---
 nixos/modules/installer/cd-dvd/iso-image.nix  | 12 ++--
 .../cd-dvd/system-tarball-fuloong2f.nix       |  2 +-
 .../cd-dvd/system-tarball-sheevaplug.nix      |  2 +-
 nixos/modules/system/activation/top-level.nix |  2 +-
 nixos/modules/system/boot/kernel.nix          | 71 ++++++++++++++++++-
 nixos/tests/boot.nix                          |  2 +-
 nixos/tests/installer.nix                     |  2 +-
 nixos/tests/virtualbox.nix                    |  2 +-
 8 files changed, 81 insertions(+), 14 deletions(-)

diff --git a/nixos/modules/installer/cd-dvd/iso-image.nix b/nixos/modules/installer/cd-dvd/iso-image.nix
index 8891ce0b6667..1396c99be853 100644
--- a/nixos/modules/installer/cd-dvd/iso-image.nix
+++ b/nixos/modules/installer/cd-dvd/iso-image.nix
@@ -41,21 +41,21 @@ let
     LABEL boot
     MENU LABEL NixOS ${config.system.nixosLabel}${config.isoImage.appendToMenuLabel}
     LINUX /boot/bzImage
-    APPEND init=${config.system.build.toplevel}/init ${toString config.boot.kernelParams}
+    APPEND init=${config.system.build.toplevel}/init ${toString config.boot.kernelParamList}
     INITRD /boot/initrd
 
     # A variant to boot with 'nomodeset'
     LABEL boot-nomodeset
     MENU LABEL NixOS ${config.system.nixosVersion}${config.isoImage.appendToMenuLabel} (with nomodeset)
     LINUX /boot/bzImage
-    APPEND init=${config.system.build.toplevel}/init ${toString config.boot.kernelParams} nomodeset
+    APPEND init=${config.system.build.toplevel}/init ${toString config.boot.kernelParamList} nomodeset
     INITRD /boot/initrd
 
     # A variant to boot with 'copytoram'
     LABEL boot-copytoram
     MENU LABEL NixOS ${config.system.nixosVersion}${config.isoImage.appendToMenuLabel} (with copytoram)
     LINUX /boot/bzImage
-    APPEND init=${config.system.build.toplevel}/init ${toString config.boot.kernelParams} copytoram
+    APPEND init=${config.system.build.toplevel}/init ${toString config.boot.kernelParamList} copytoram
     INITRD /boot/initrd
   '';
 
@@ -77,19 +77,19 @@ let
     echo "title NixOS Live CD" > $out/loader/entries/nixos-livecd.conf
     echo "linux /boot/bzImage" >> $out/loader/entries/nixos-livecd.conf
     echo "initrd /boot/initrd" >> $out/loader/entries/nixos-livecd.conf
-    echo "options init=${config.system.build.toplevel}/init ${toString config.boot.kernelParams}" >> $out/loader/entries/nixos-livecd.conf
+    echo "options init=${config.system.build.toplevel}/init ${toString config.boot.kernelParamList}" >> $out/loader/entries/nixos-livecd.conf
 
     # A variant to boot with 'nomodeset'
     echo "title NixOS Live CD (with nomodeset)" > $out/loader/entries/nixos-livecd-nomodeset.conf
     echo "linux /boot/bzImage" >> $out/loader/entries/nixos-livecd-nomodeset.conf
     echo "initrd /boot/initrd" >> $out/loader/entries/nixos-livecd-nomodeset.conf
-    echo "options init=${config.system.build.toplevel}/init ${toString config.boot.kernelParams} nomodeset" >> $out/loader/entries/nixos-livecd-nomodeset.conf
+    echo "options init=${config.system.build.toplevel}/init ${toString config.boot.kernelParamList} nomodeset" >> $out/loader/entries/nixos-livecd-nomodeset.conf
 
     # A variant to boot with 'copytoram'
     echo "title NixOS Live CD (with copytoram)" > $out/loader/entries/nixos-livecd-copytoram.conf
     echo "linux /boot/bzImage" >> $out/loader/entries/nixos-livecd-copytoram.conf
     echo "initrd /boot/initrd" >> $out/loader/entries/nixos-livecd-copytoram.conf
-    echo "options init=${config.system.build.toplevel}/init ${toString config.boot.kernelParams} copytoram" >> $out/loader/entries/nixos-livecd-copytoram.conf
+    echo "options init=${config.system.build.toplevel}/init ${toString config.boot.kernelParamList} copytoram" >> $out/loader/entries/nixos-livecd-copytoram.conf
 
     echo "default nixos-livecd" > $out/loader/loader.conf
     echo "timeout ${builtins.toString config.boot.loader.timeout}" >> $out/loader/loader.conf
diff --git a/nixos/modules/installer/cd-dvd/system-tarball-fuloong2f.nix b/nixos/modules/installer/cd-dvd/system-tarball-fuloong2f.nix
index ba84cd51098f..d92d1b396cc5 100644
--- a/nixos/modules/installer/cd-dvd/system-tarball-fuloong2f.nix
+++ b/nixos/modules/installer/cd-dvd/system-tarball-fuloong2f.nix
@@ -26,7 +26,7 @@ let
   # A clue for the kernel loading
   kernelParams = pkgs.writeText "kernel-params.txt" ''
     Kernel Parameters:
-      init=/boot/init systemConfig=/boot/init ${toString config.boot.kernelParams}
+      init=/boot/init systemConfig=/boot/init ${toString config.boot.kernelParamList}
   '';
 
   # System wide nixpkgs config
diff --git a/nixos/modules/installer/cd-dvd/system-tarball-sheevaplug.nix b/nixos/modules/installer/cd-dvd/system-tarball-sheevaplug.nix
index 7ec09acd5919..457d1e5039cc 100644
--- a/nixos/modules/installer/cd-dvd/system-tarball-sheevaplug.nix
+++ b/nixos/modules/installer/cd-dvd/system-tarball-sheevaplug.nix
@@ -30,7 +30,7 @@ let
   # A clue for the kernel loading
   kernelParams = pkgs.writeText "kernel-params.txt" ''
     Kernel Parameters:
-      init=${config.system.build.toplevel}/init ${toString config.boot.kernelParams}
+      init=${config.system.build.toplevel}/init ${toString config.boot.kernelParamList}
   '';
 
 
diff --git a/nixos/modules/system/activation/top-level.nix b/nixos/modules/system/activation/top-level.nix
index 67cb2264e3f3..d7e5d304f4c2 100644
--- a/nixos/modules/system/activation/top-level.nix
+++ b/nixos/modules/system/activation/top-level.nix
@@ -115,7 +115,7 @@ let
       systemd = config.systemd.package;
 
       inherit children;
-      kernelParams = config.boot.kernelParams;
+      kernelParams = config.boot.kernelParamList;
       installBootLoader =
         config.system.build.installBootLoader
         or "echo 'Warning: do not know how to make this configuration bootable; please enable a boot loader.' 1>&2; true";
diff --git a/nixos/modules/system/boot/kernel.nix b/nixos/modules/system/boot/kernel.nix
index cf70a891c0ca..62d78b32e195 100644
--- a/nixos/modules/system/boot/kernel.nix
+++ b/nixos/modules/system/boot/kernel.nix
@@ -54,9 +54,76 @@ in
     };
 
     boot.kernelParams = mkOption {
+      type = let
+        coerce = list: let
+          mkItem = item: let
+            splitted = builtins.match "([^=]*)=(.*)" item;
+          in if splitted == null then nameValuePair item true
+             else nameValuePair (head splitted) (last splitted);
+        in listToAttrs (map mkItem list);
+        targetType = with types; attrsOf (either (either bool int) str);
+      in with types; coercedTo (listOf str) coerce targetType;
+      default = {};
+      example = {
+        acpi_apic_instance = 2;
+        tmem = true;
+        nf_conntrack.acct = 1;
+        acpi_osi = "Windows 2000";
+      };
+      description = let
+        docUrl = "https://www.kernel.org/doc/html/latest/admin-guide/"
+               + "kernel-parameters.html";
+      in ''
+        An attribute set of kernel command line paramaters, where the attribute
+        name denotes a particular parameter. If the attribute value is
+        <literal>true</literal> the attribute name is passed verbatim and if
+        it's <literal>false</literal> the parameter is dropped entirely.
+
+        Have a look at the <link xlink:href="${docUrl}">documentation</link>
+        for possible values.
+      '';
+    };
+
+    boot.initArgs = mkOption {
+      type = types.listOf types.str;
+      default = [];
+      example = [ "--crash-shell" "--crash-vt=1" ];
+      description = ''
+        Arguments passed to <citerefentry>
+          <refentrytitle>init</refentrytitle>
+          <manvolnum>1</manvolnum>
+        </citerefentry> via kernel parameters.
+
+        You could directly use <option>boot.kernelParams</option> to do the
+        same thing, but if there are collisions with existing kernel parameters
+        it's very likely that the init argument is silently ignored.
+
+        Furthermore, passing init arguments via
+        <option>boot.kernelParams</option> will cause the arguments to be
+        sorted, so it's unsuitable if you use an init that depends on the order
+        of arguments.
+      '';
+    };
+
+    boot.kernelParamList = mkOption {
       type = types.listOf types.str;
-      default = [ ];
-      description = "Parameters added to the kernel command line.";
+      default = let
+        enabled = filterAttrs (const (v: v != false)) config.boot.kernelParams;
+        hasSpace = val: builtins.match ".* .*" val != null;
+        mkStrVal = val: if hasSpace val then "\"${val}\"" else val;
+        mkItem = key: val: if val == true then key
+                           else "${key}=${mkStrVal (toString val)}";
+        initArgSep = optional (config.boot.initArgs != []) "--";
+      in mapAttrsToList mkItem enabled ++ initArgSep ++ config.boot.initArgs;
+      internal = true;
+      readOnly = true;
+      description = ''
+        Kernel command line parameters provided as a list.
+
+        This option is only for internal purposes if you want to get the values
+        of <option>boot.kernelParams</option> as a list of strings with proper
+        quoting and handling of boolean options.
+      '';
     };
 
     boot.consoleLogLevel = mkOption {
diff --git a/nixos/tests/boot.nix b/nixos/tests/boot.nix
index 69ab4755e444..df60a695a41f 100644
--- a/nixos/tests/boot.nix
+++ b/nixos/tests/boot.nix
@@ -62,7 +62,7 @@ in {
         text = ''
           #!ipxe
           dhcp
-          kernel bzImage init=${config.system.build.toplevel}/init ${toString config.boot.kernelParams} console=ttyS0
+          kernel bzImage init=${config.system.build.toplevel}/init ${toString config.boot.kernelParamList} console=ttyS0
           initrd initrd
           boot
         '';
diff --git a/nixos/tests/installer.nix b/nixos/tests/installer.nix
index a8090dc62eec..e9a36d93aab3 100644
--- a/nixos/tests/installer.nix
+++ b/nixos/tests/installer.nix
@@ -420,7 +420,7 @@ in {
         );
       '';
       extraConfig = ''
-        boot.kernelParams = lib.mkAfter [ "console=tty0" ];
+        boot.kernelParams.console = lib.mkForce "tty0";
       '';
       enableOCR = true;
       preBootCommands = ''
diff --git a/nixos/tests/virtualbox.nix b/nixos/tests/virtualbox.nix
index 4f7cb176d96f..ccb3daa10e45 100644
--- a/nixos/tests/virtualbox.nix
+++ b/nixos/tests/virtualbox.nix
@@ -123,7 +123,7 @@ let
 
     cat > /mnt/grub/grub.cfg <<GRUB
     set root=hd0,1
-    linux /linux ${concatStringsSep " " cfg.boot.kernelParams}
+    linux /linux ${concatStringsSep " " cfg.boot.kernelParamList}
     initrd /initrd
     boot
     GRUB
