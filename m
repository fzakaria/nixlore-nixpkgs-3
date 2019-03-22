From: "betaboon" <betaboon@0x80.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/refind: init
Date: Fri, 22 Mar 2019 10:22:10 +0000
Message-ID: <58121.patch.8628a0ecc318@nixpkgs.nixlore.dev>
In-Reply-To: <58121@nixpkgs.nixlore.dev>
References: <58121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58121/commits/8628a0ecc3181b7bec40410c406a2aeefcf77b5b
X-GitHub-Login: betaboon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/module-list.nix                 |   1 +
 .../boot/loader/refind/refind-builder.py      | 218 ++++++++++++++++++
 .../system/boot/loader/refind/refind.nix      | 112 +++++++++
 nixos/tests/installer.nix                     |  41 +++-
 4 files changed, 369 insertions(+), 3 deletions(-)
 create mode 100644 nixos/modules/system/boot/loader/refind/refind-builder.py
 create mode 100644 nixos/modules/system/boot/loader/refind/refind.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index f7c66166c5c5..8992d90725e8 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -902,6 +902,7 @@
   ./system/boot/loader/init-script/init-script.nix
   ./system/boot/loader/loader.nix
   ./system/boot/loader/raspberrypi/raspberrypi.nix
+  ./system/boot/loader/refind/refind.nix
   ./system/boot/loader/systemd-boot/systemd-boot.nix
   ./system/boot/luksroot.nix
   ./system/boot/modprobe.nix
diff --git a/nixos/modules/system/boot/loader/refind/refind-builder.py b/nixos/modules/system/boot/loader/refind/refind-builder.py
new file mode 100644
index 000000000000..0a9f65e067e0
--- /dev/null
+++ b/nixos/modules/system/boot/loader/refind/refind-builder.py
@@ -0,0 +1,218 @@
+#! @python3@/bin/python3 -B
+import argparse
+import os
+import os.path
+import sys
+import errno
+import subprocess
+import glob
+import datetime
+import shutil
+import ctypes
+libc = ctypes.CDLL("libc.so.6")
+
+
+def mkdir_p(path):
+    try:
+        os.makedirs(path)
+    except OSError as e:
+        if e.errno != errno.EEXIST or not os.path.isdir(path):
+            raise
+
+
+def system_dir(profile, generation):
+    if profile:
+        return "/nix/var/nix/profiles/system-profiles/%s-%d-link" % (profile, generation)
+    return "/nix/var/nix/profiles/system-%d-link" % (generation)
+
+
+def copy_if_not_exists(source, dest):
+    if not os.path.exists(dest):
+        shutil.copyfile(source, dest)
+
+
+def get_generations(profile=None):
+    gen_list = subprocess.check_output([
+        "@nix@/bin/nix-env",
+        "--list-generations",
+        "-p",
+        "/nix/var/nix/profiles/%s" % ("system-profiles/" + profile if profile else "system"),
+        "--option", "build-users-group", ""
+    ], universal_newlines=True)
+    gen_lines = gen_list.split('\n')
+    gen_lines.pop()
+    return [(profile, int(line.split()[0])) for line in gen_lines]
+
+
+def get_profiles():
+    if os.path.isdir("/nix/var/nix/profiles/system-profiles/"):
+        return [
+            x for x in os.listdir("/nix/var/nix/profiles/system-profiles/")
+            if not x.endswith("-link")
+        ]
+    return []
+
+
+def profile_path(profile, generation, name):
+    return os.readlink("%s/%s" % (system_dir(profile, generation), name))
+
+
+def copy_from_profile(profile, generation, name, dry_run=False):
+    store_file_path = profile_path(profile, generation, name)
+    suffix = os.path.basename(store_file_path)
+    store_dir = os.path.basename(os.path.dirname(store_file_path))
+    efi_file_path = "/efi/nixos/%s-%s.efi" % (store_dir, suffix)
+    if not dry_run:
+        copy_if_not_exists(store_file_path, "@efiSysMountPoint@%s" % (efi_file_path))
+    return efi_file_path
+
+
+def describe_generation(generation_dir):
+    try:
+        with open("%s/nixos-version" % generation_dir) as f:
+            nixos_version = f.read()
+    except IOError:
+        nixos_version = "Unknown"
+
+    kernel_dir = os.path.dirname(os.path.realpath("%s/kernel" % generation_dir))
+    module_dir = glob.glob("%s/lib/modules/*" % kernel_dir)[0]
+    kernel_version = os.path.basename(module_dir)
+
+    build_time = int(os.path.getctime(generation_dir))
+    build_date = datetime.datetime.fromtimestamp(build_time).strftime('%F')
+
+    description = "NixOS {}, Linux Kernel {}, Built on {}".format(
+        nixos_version, kernel_version, build_date
+    )
+
+    return description
+
+
+def generation_details(profile, generation):
+    kernel = copy_from_profile(profile, generation, "kernel")
+    initrd = copy_from_profile(profile, generation, "initrd")
+    generation_dir = os.readlink(system_dir(profile, generation))
+    kernel_params = "systemConfig=%s init=%s/init " % (generation_dir, generation_dir)
+    with open("%s/kernel-params" % (generation_dir)) as params_file:
+        kernel_params = kernel_params + params_file.read()
+    description = describe_generation(generation_dir)
+    return {
+        "profile": profile,
+        "generation": generation,
+        "kernel": kernel,
+        "initrd": initrd,
+        "kernel_params": kernel_params,
+        "description": description
+    }
+
+
+MENU_ENTRY = """
+menuentry "NixOS" {{
+    loader {kernel}
+    initrd {initrd}
+    options "{kernel_params}"
+    {submenuentries}
+}}
+"""
+
+SUBMENUENTRY = """
+    submenuentry "Generation {generation} {description}" {{
+        loader {kernel}
+        initrd {initrd}
+        options "{kernel_params}"
+    }}
+"""
+
+
+def write_refind_config(path, default_generation, generations):
+    with open(path, 'w') as f:
+        if "@canTouchEfiVariables@" == "1":
+            f.write("use_nvram true\n")
+        else:
+            f.write("use_nvram false\n")
+
+        if "@timeout@" != "":
+            f.write("timeout @timeout@\n")
+
+        # prevent refind from adding boot-entries for kernels in /EFI/nixos
+        # this is done so that the default_selection will not mistakenly use the wrong entry
+        f.write("dont_scan_dirs ESP:/EFI/nixos\n")
+        f.write("default_selection NixOS\n")
+
+        f.write('''@extraConfig@''')
+
+        rev_generations = sorted(generations, key=lambda x: x[1], reverse=True)
+        submenuentries = []
+        for generation in rev_generations:
+            submenuentries.append(SUBMENUENTRY.format(
+                **generation_details(*generation)
+            ))
+
+        f.write(MENU_ENTRY.format(
+            **generation_details(*default_generation),
+            submenuentries="\n".join(submenuentries)
+        ))
+
+
+def main():
+    parser = argparse.ArgumentParser(description='Update NixOS-related systemd-boot files')
+    parser.add_argument('default_config', metavar='DEFAULT-CONFIG', help='The default NixOS config to boot')
+    args = parser.parse_args()
+
+    if "@installAsRemovable@":
+        install_target = "@efiSysMountPoint@/EFI/BOOT"
+    else:
+        install_target = "@efiSysMountPoint@/EFI/refind"
+
+    mkdir_p(install_target)
+    mkdir_p("@efiSysMountPoint@/efi/nixos")
+
+    generations = get_generations()
+    for profile in get_profiles():
+        generations += get_generations(profile)
+    default_generation = None
+    for generation in generations:
+        if os.readlink(system_dir(*generation)) == args.default_config:
+            default_generation = generation
+
+    # write config before installing refind in order to enforce update
+    # this results in using the location of refind.conf as install-directory
+    write_refind_config(
+        "%s/refind.conf" % install_target,
+        default_generation,
+        generations
+    )
+
+    if os.getenv("NIXOS_INSTALL_BOOTLOADER") == "1":
+        subprocess.check_call(
+            ["@refind@/bin/refind-install", "--yes"],
+            env={"PATH": ":".join([
+                "@efibootmgr@/bin",
+                "@coreutils@/bin",
+                "@utillinux@/bin",
+                "@gnugrep@/bin",
+                "@gnused@/bin",
+                "@gawk@/bin",
+            ])}
+        )
+
+    if "@extras@" != "":
+        extras_dir = "%s/extras" % install_target
+        # Create a backup of the extras directory just in case.
+        if os.path.exists(extras_dir):
+            if os.path.exists(extras_dir + "-backup"):
+                shutil.rmtree(extras_dir + "-backup")
+            os.rename(extras_dir, extras_dir + "-backup")
+        shutil.copytree("@extras@", extras_dir)
+
+    # Since fat32 provides little recovery facilities after a crash,
+    # it can leave the system in an unbootable state, when a crash/outage
+    # happens shortly after an update. To decrease the likelihood of this
+    # event sync the efi filesystem after each update.
+    rc = libc.syncfs(os.open("@efiSysMountPoint@", os.O_RDONLY))
+    if rc != 0:
+        print("could not sync @efiSysMountPoint@: {}".format(os.strerror(rc)), file=sys.stderr)
+
+
+if __name__ == '__main__':
+    main()
diff --git a/nixos/modules/system/boot/loader/refind/refind.nix b/nixos/modules/system/boot/loader/refind/refind.nix
new file mode 100644
index 000000000000..092e6ddc54d4
--- /dev/null
+++ b/nixos/modules/system/boot/loader/refind/refind.nix
@@ -0,0 +1,112 @@
+{ config, lib, pkgs, ... }:
+
+with lib;
+
+let
+
+  cfg = config.boot.loader.refind;
+
+  efi = config.boot.loader.efi;
+
+  refindBuilder = pkgs.substituteAll {
+    src = ./refind-builder.py;
+
+    isExecutable = true;
+
+    inherit (pkgs) python3;
+
+    nix = config.nix.package.out;
+
+    timeout = if config.boot.loader.timeout != null then config.boot.loader.timeout else "";
+
+    extraConfig = cfg.extraConfig;
+
+    extras = if cfg.extras != null then cfg.extras else "";
+
+    installAsRemovable = cfg.installAsRemovable;
+
+    inherit (pkgs) refind efibootmgr coreutils gnugrep gnused gawk utillinux;
+
+    inherit (efi) efiSysMountPoint canTouchEfiVariables;
+  };
+
+in {
+
+  options.boot.loader.refind = {
+    enable = mkOption {
+      description = "Whether to enable the refind EFI boot manager";
+      type = types.bool;
+      default = false;
+    };
+
+    installAsRemovable = mkOption {
+      default = false;
+      type = types.bool;
+      description = ''
+        Unless you turn this on, rEFInd will install itself in
+        <literal>boot.loader.efi.efiSysMountPoint</literal> (namely
+        <literal>EFI/refind/refind_$arch.efi</literal>)
+        If you've set <literal>boot.loader.efi.canTouchEfiVariables</literal>
+        *AND* you are currently booted in UEFI mode, then rEFInd will use
+        <literal>efibootmgr</literal> to modify the boot order in the
+        EFI variables of your firmware to include this location. If you are
+        *not* booted in UEFI mode at the time rEFInd is being installed, the
+        NVRAM will not be modified, and your system will not find rEFInd at
+        boot time. However, rEFInd will still return success so you may miss
+        the warning that gets printed ("<literal>efibootmgr: EFI variables
+        are not supported on this system.</literal>").</para>
+
+        <para>If you turn this feature on, rEFInd will install itself in a
+        special location within <literal>efiSysMountPoint</literal> (namely
+        <literal>EFI/boot/boot$arch.efi</literal>) which the firmwares
+        are hardcoded to try first, regardless of NVRAM EFI variables.</para>
+
+        <para>To summarize, turn this on if:
+        <itemizedlist>
+          <listitem><para>You are installing NixOS and want it to boot in UEFI mode,
+          but you are currently booted in legacy mode</para></listitem>
+          <listitem><para>You want to make a drive that will boot regardless of
+          the NVRAM state of the computer (like a USB "removable" drive)</para></listitem>
+          <listitem><para>You simply dislike the idea of depending on NVRAM
+          state to make your drive bootable</para></listitem>
+        </itemizedlist>
+      '';
+    };
+
+    extraConfig = mkOption {
+      description = "Extra configuration text appended to refind.conf";
+      type = types.lines;
+      default = "";
+    };
+
+    extras = mkOption {
+      description = "Extra content to be copied to extras-directory.";
+      type = types.nullOr types.path;
+      default = null;
+    };
+  };
+
+  config = mkIf cfg.enable {
+    assertions = [
+      {
+        assertion = config.boot.kernelPackages.kernel.features.efiBootStub or true;
+        message = "This kernel does not support the EFI boot stub";
+      }
+    ];
+
+    boot.loader.grub.enable = mkDefault false;
+
+    boot.loader.supportsInitrdSecrets = false; # TODO what does this do ?
+
+    system = {
+      build.installBootLoader = refindBuilder;
+
+      boot.loader.id = "refind";
+
+      requiredKernelConfig = with config.lib.kernelConfig; [
+        (isYes "EFI_STUB")
+      ];
+    };
+  };
+
+}
diff --git a/nixos/tests/installer.nix b/nixos/tests/installer.nix
index eb1f4f192dd1..2eca395c31db 100644
--- a/nixos/tests/installer.nix
+++ b/nixos/tests/installer.nix
@@ -46,6 +46,11 @@ let
           boot.loader.systemd-boot.enable = true;
         ''}
 
+        ${optionalString (bootLoader == "refind") ''
+          boot.loader.refind.enable = true;
+          boot.loader.refind.installAsRemovable = true; # required as initial nixos-install is run in bios-mode
+        ''}
+
         users.users.alice = {
           isNormalUser = true;
           home = "/home/alice";
@@ -69,7 +74,9 @@ let
                   }:
     let
       iface = if grubVersion == 1 then "ide" else "virtio";
-      isEfi = bootLoader == "systemd-boot" || (bootLoader == "grub" && grubUseEfi);
+      isEfi = bootLoader == "systemd-boot"
+        || bootLoader == "refind"
+        || (bootLoader == "grub" && grubUseEfi);
 
       # FIXME don't duplicate the -enable-kvm etc. flags here yet again!
       qemuFlags =
@@ -131,6 +138,8 @@ let
 
       ${if bootLoader == "grub" then
           ''$machine->succeed("test -e /boot/grub");''
+        else if bootLoader == "refind" then
+          ''$machine->succeed("test -e /boot/EFI/BOOT/refind.conf");''
         else
           ''$machine->succeed("test -e /boot/loader/loader.conf");''
       }
@@ -228,7 +237,7 @@ let
   makeInstallerTest = name:
     { createPartitions, preBootCommands ? "", extraConfig ? ""
     , extraInstallerConfig ? {}
-    , bootLoader ? "grub" # either "grub" or "systemd-boot"
+    , bootLoader ? "grub" # either "grub" or "systemd-boot" or "refind"
     , grubVersion ? 2, grubDevice ? "/dev/vda", grubIdentifier ? "uuid", grubUseEfi ? false
     , enableOCR ? false, meta ? {}
     , testCloneConfig ? false
@@ -265,6 +274,7 @@ let
               if grubVersion == 1 then "scsi" else "virtio";
 
             boot.loader.systemd-boot.enable = mkIf (bootLoader == "systemd-boot") true;
+            boot.loader.refind.enable = mkIf (bootLoader == "refind") true;
 
             hardware.enableAllFirmware = mkForce false;
 
@@ -291,7 +301,8 @@ let
                 curl
               ]
               ++ optional (bootLoader == "grub" && grubVersion == 1) pkgs.grub
-              ++ optionals (bootLoader == "grub" && grubVersion == 2) [ pkgs.grub2 pkgs.grub2_efi ];
+              ++ optionals (bootLoader == "grub" && grubVersion == 2) [ pkgs.grub2 pkgs.grub2_efi ]
+              ++ optional (bootLoader == "refind") pkgs.refind;
 
             nix.binaryCaches = mkForce [ ];
             nix.extraOptions =
@@ -381,6 +392,28 @@ let
         grubUseEfi = true;
     };
 
+  simple-uefi-refind-config =
+    { createPartitions =
+        ''
+          $machine->succeed(
+              "flock /dev/vda parted --script /dev/vda -- mklabel gpt"
+              . " mkpart ESP fat32 1M 50MiB" # /boot
+              . " set 1 boot on"
+              . " mkpart primary linux-swap 50MiB 1024MiB"
+              . " mkpart primary ext2 1024MiB -1MiB", # /
+              "udevadm settle",
+              "mkswap /dev/vda2 -L swap",
+              "swapon -L swap",
+              "mkfs.ext3 -L nixos /dev/vda3",
+              "mount LABEL=nixos /mnt",
+              "mkfs.vfat -n BOOT /dev/vda1",
+              "mkdir -p /mnt/boot",
+              "mount LABEL=BOOT /mnt/boot",
+          );
+        '';
+        bootLoader = "refind";
+    };
+
   clone-test-extraconfig = { extraConfig =
          ''
          environment.systemPackages = [ pkgs.grub2 ];
@@ -442,6 +475,8 @@ in {
   # Test cloned configurations with the uefi grub configuration
   simpleUefiGrubClone = makeInstallerTest "simpleUefiGrubClone" (simple-uefi-grub-config // clone-test-extraconfig);
 
+  simpleUefiRefind = makeInstallerTest "simpleUefiRefind" simple-uefi-refind-config;
+
   # Same as the previous, but now with a separate /boot partition.
   separateBoot = makeInstallerTest "separateBoot"
     { createPartitions =
