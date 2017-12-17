From: "zimbatm" <zimbatm@zimbatm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] nixos: move profiles out of the modules/
Date: Sun, 17 Dec 2017 21:13:23 +0000
Message-ID: <32776.patch.28bbc723d3a3@nixpkgs.nixlore.dev>
In-Reply-To: <32776@nixpkgs.nixlore.dev>
References: <32776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32776/commits/28bbc723d3a32a0deccd8fbf34e9d781bc266ebb
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Modules should not have side-effects on the system unless explicitly
enabled.
---
 .../installer/tools/nixos-generate-config.pl  |   2 +-
 nixos/modules/profiles                        |   1 +
 nixos/modules/profiles/all-hardware.nix       |  57 ----------
 nixos/modules/profiles/base.nix               |  53 ---------
 nixos/modules/profiles/clone-config.nix       | 101 ------------------
 nixos/modules/profiles/demo.nix               |  13 ---
 nixos/modules/profiles/docker-container.nix   |  52 ---------
 nixos/modules/profiles/graphical.nix          |  15 ---
 nixos/modules/profiles/hardened.nix           |  85 ---------------
 nixos/modules/profiles/headless.nix           |  26 -----
 .../modules/profiles/installation-device.nix  |  84 ---------------
 nixos/modules/profiles/minimal.nix            |  19 ----
 nixos/modules/profiles/qemu-guest.nix         |  19 ----
 nixos/profiles/all-hardware.nix               |  57 ++++++++++
 nixos/profiles/base.nix                       |  53 +++++++++
 nixos/profiles/clone-config.nix               | 101 ++++++++++++++++++
 nixos/profiles/demo.nix                       |  13 +++
 nixos/profiles/docker-container.nix           |  52 +++++++++
 nixos/profiles/graphical.nix                  |  15 +++
 nixos/profiles/hardened.nix                   |  85 +++++++++++++++
 nixos/profiles/headless.nix                   |  26 +++++
 nixos/profiles/installation-device.nix        |  84 +++++++++++++++
 nixos/profiles/minimal.nix                    |  19 ++++
 nixos/profiles/qemu-guest.nix                 |  19 ++++
 nixos/release.nix                             |   2 +-
 nixos/tests/ec2.nix                           |   6 +-
 nixos/tests/hardened.nix                      |   2 +-
 nixos/tests/initrd-network.nix                |   2 +-
 nixos/tests/installer.nix                     |   4 +-
 nixos/tests/simple.nix                        |   2 +-
 nixos/tests/virtualbox.nix                    |   2 +-
 31 files changed, 536 insertions(+), 535 deletions(-)
 create mode 120000 nixos/modules/profiles
 delete mode 100644 nixos/modules/profiles/all-hardware.nix
 delete mode 100644 nixos/modules/profiles/base.nix
 delete mode 100644 nixos/modules/profiles/clone-config.nix
 delete mode 100644 nixos/modules/profiles/demo.nix
 delete mode 100644 nixos/modules/profiles/docker-container.nix
 delete mode 100644 nixos/modules/profiles/graphical.nix
 delete mode 100644 nixos/modules/profiles/hardened.nix
 delete mode 100644 nixos/modules/profiles/headless.nix
 delete mode 100644 nixos/modules/profiles/installation-device.nix
 delete mode 100644 nixos/modules/profiles/minimal.nix
 delete mode 100644 nixos/modules/profiles/qemu-guest.nix
 create mode 100644 nixos/profiles/all-hardware.nix
 create mode 100644 nixos/profiles/base.nix
 create mode 100644 nixos/profiles/clone-config.nix
 create mode 100644 nixos/profiles/demo.nix
 create mode 100644 nixos/profiles/docker-container.nix
 create mode 100644 nixos/profiles/graphical.nix
 create mode 100644 nixos/profiles/hardened.nix
 create mode 100644 nixos/profiles/headless.nix
 create mode 100644 nixos/profiles/installation-device.nix
 create mode 100644 nixos/profiles/minimal.nix
 create mode 100644 nixos/profiles/qemu-guest.nix

diff --git a/nixos/modules/installer/tools/nixos-generate-config.pl b/nixos/modules/installer/tools/nixos-generate-config.pl
index 7c737e84de0a..ef4364398a3e 100644
--- a/nixos/modules/installer/tools/nixos-generate-config.pl
+++ b/nixos/modules/installer/tools/nixos-generate-config.pl
@@ -272,7 +272,7 @@ if ($virt eq "oracle") {
 
 # Likewise for QEMU.
 if ($virt eq "qemu" || $virt eq "kvm" || $virt eq "bochs") {
-    push @imports, "<nixpkgs/nixos/modules/profiles/qemu-guest.nix>";
+    push @imports, "<nixpkgs/nixos/profiles/qemu-guest.nix>";
 }
 
 # Also for Hyper-V.
diff --git a/nixos/modules/profiles b/nixos/modules/profiles
new file mode 120000
index 000000000000..c2968eea0231
--- /dev/null
+++ b/nixos/modules/profiles
@@ -0,0 +1 @@
+../profiles/
\ No newline at end of file
diff --git a/nixos/modules/profiles/all-hardware.nix b/nixos/modules/profiles/all-hardware.nix
deleted file mode 100644
index f56640f19782..000000000000
--- a/nixos/modules/profiles/all-hardware.nix
+++ /dev/null
@@ -1,57 +0,0 @@
-# This module enables all hardware supported by NixOS: i.e., all
-# firmware is included, and all devices from which one may boot are
-# enabled in the initrd.  Its primary use is in the NixOS installation
-# CDs.
-
-{ config, pkgs, ... }:
-
-{
-
-  # The initrd has to contain any module that might be necessary for
-  # supporting the most important parts of HW like drives.
-  boot.initrd.availableKernelModules =
-    [ # SATA/PATA support.
-      "ahci"
-
-      "ata_piix"
-
-      "sata_inic162x" "sata_nv" "sata_promise" "sata_qstor"
-      "sata_sil" "sata_sil24" "sata_sis" "sata_svw" "sata_sx4"
-      "sata_uli" "sata_via" "sata_vsc"
-
-      "pata_ali" "pata_amd" "pata_artop" "pata_atiixp" "pata_efar"
-      "pata_hpt366" "pata_hpt37x" "pata_hpt3x2n" "pata_hpt3x3"
-      "pata_it8213" "pata_it821x" "pata_jmicron" "pata_marvell"
-      "pata_mpiix" "pata_netcell" "pata_ns87410" "pata_oldpiix"
-      "pata_pcmcia" "pata_pdc2027x" "pata_qdi" "pata_rz1000"
-      "pata_serverworks" "pata_sil680" "pata_sis"
-      "pata_sl82c105" "pata_triflex" "pata_via"
-      "pata_winbond"
-
-      # SCSI support (incomplete).
-      "3w-9xxx" "3w-xxxx" "aic79xx" "aic7xxx" "arcmsr"
-
-      # USB support, especially for booting from USB CD-ROM
-      # drives.
-      "usb_storage"
-
-      # Firewire support.  Not tested.
-      "ohci1394" "sbp2"
-
-      # Virtio (QEMU, KVM etc.) support.
-      "virtio_net" "virtio_pci" "virtio_blk" "virtio_scsi" "virtio_balloon" "virtio_console"
-
-      # VMware support.
-      "mptspi" "vmw_balloon" "vmwgfx" "vmw_vmci" "vmw_vsock_vmci_transport" "vmxnet3" "vsock"
-
-      # Hyper-V support.
-      "hv_storvsc"
-    ];
-
-  # Include lots of firmware.
-  hardware.enableRedistributableFirmware = true;
-
-  imports =
-    [ ../hardware/network/zydas-zd1211.nix ];
-
-}
diff --git a/nixos/modules/profiles/base.nix b/nixos/modules/profiles/base.nix
deleted file mode 100644
index 39b8553976eb..000000000000
--- a/nixos/modules/profiles/base.nix
+++ /dev/null
@@ -1,53 +0,0 @@
-# This module defines the software packages included in the "minimal"
-# installation CD.  It might be useful elsewhere.
-
-{ config, lib, pkgs, ... }:
-
-{
-  # Include some utilities that are useful for installing or repairing
-  # the system.
-  environment.systemPackages = [
-    pkgs.w3m-nox # needed for the manual anyway
-    pkgs.testdisk # useful for repairing boot problems
-    pkgs.mssys # for writing Microsoft boot sectors / MBRs
-    pkgs.efibootmgr
-    pkgs.efivar
-    pkgs.parted
-    pkgs.gptfdisk
-    pkgs.ddrescue
-    pkgs.ccrypt
-    pkgs.cryptsetup # needed for dm-crypt volumes
-
-    # Some networking tools.
-    pkgs.fuse
-    pkgs.fuse3
-    pkgs.sshfs-fuse
-    pkgs.socat
-    pkgs.screen
-
-    # Hardware-related tools.
-    pkgs.sdparm
-    pkgs.hdparm
-    pkgs.dmraid
-    pkgs.smartmontools # for diagnosing hard disks
-    pkgs.pciutils
-    pkgs.usbutils
-
-    # Tools to create / manipulate filesystems.
-    pkgs.ntfsprogs # for resizing NTFS partitions
-    pkgs.dosfstools
-    pkgs.xfsprogs.bin
-    pkgs.jfsutils
-    pkgs.f2fs-tools
-
-    # Some compression/archiver tools.
-    pkgs.unzip
-    pkgs.zip
-  ];
-
-  # Include support for various filesystems.
-  boot.supportedFilesystems = [ "btrfs" "reiserfs" "vfat" "f2fs" "xfs" "ntfs" "cifs" ];
-
-  # Configure host id for ZFS to work
-  networking.hostId = lib.mkDefault "8425e349";
-}
diff --git a/nixos/modules/profiles/clone-config.nix b/nixos/modules/profiles/clone-config.nix
deleted file mode 100644
index 77d86f8d7405..000000000000
--- a/nixos/modules/profiles/clone-config.nix
+++ /dev/null
@@ -1,101 +0,0 @@
-{ config, lib, pkgs, modules, ... }:
-
-with lib;
-
-let
-
-  # Location of the repository on the harddrive
-  nixosPath = toString ../..;
-
-  # Check if the path is from the NixOS repository
-  isNixOSFile = path:
-    let s = toString path; in
-      removePrefix nixosPath s != s;
-
-  # Copy modules given as extra configuration files.  Unfortunately, we
-  # cannot serialized attribute set given in the list of modules (that's why
-  # you should use files).
-  moduleFiles =
-    # FIXME: use typeOf (Nix 1.6.1).
-    filter (x: !isAttrs x && !builtins.isFunction x) modules;
-
-  # Partition module files because between NixOS and non-NixOS files.  NixOS
-  # files may change if the repository is updated.
-  partitionedModuleFiles =
-    let p = partition isNixOSFile moduleFiles; in
-    { nixos = p.right; others = p.wrong; };
-
-  # Path transformed to be valid on the installation device.  Thus the
-  # device configuration could be rebuild.
-  relocatedModuleFiles =
-    let
-      relocateNixOS = path:
-        "<nixpkgs/nixos" + removePrefix nixosPath (toString path) + ">";
-      relocateOthers = null;
-    in
-      { nixos = map relocateNixOS partitionedModuleFiles.nixos;
-        others = []; # TODO: copy the modules to the install-device repository.
-      };
-
-  # A dummy /etc/nixos/configuration.nix in the booted CD that
-  # rebuilds the CD's configuration (and allows the configuration to
-  # be modified, of course, providing a true live CD).  Problem is
-  # that we don't really know how the CD was built - the Nix
-  # expression language doesn't allow us to query the expression being
-  # evaluated.  So we'll just hope for the best.
-  configClone = pkgs.writeText "configuration.nix"
-    ''
-      { config, pkgs, ... }:
-
-      {
-        imports = [ ${toString config.installer.cloneConfigIncludes} ];
-      }
-    '';
-
-in
-
-{
-
-  options = {
-
-    installer.cloneConfig = mkOption {
-      default = true;
-      description = ''
-        Try to clone the installation-device configuration by re-using it's
-        profile from the list of imported modules.
-      '';
-    };
-
-    installer.cloneConfigIncludes = mkOption {
-      default = [];
-      example = [ "./nixos/modules/hardware/network/rt73.nix" ];
-      description = ''
-        List of modules used to re-build this installation device profile.
-      '';
-    };
-
-  };
-
-  config = {
-
-    installer.cloneConfigIncludes =
-      relocatedModuleFiles.nixos ++ relocatedModuleFiles.others;
-
-    boot.postBootCommands =
-      ''
-        # Provide a mount point for nixos-install.
-        mkdir -p /mnt
-
-        ${optionalString config.installer.cloneConfig ''
-          # Provide a configuration for the CD/DVD itself, to allow users
-          # to run nixos-rebuild to change the configuration of the
-          # running system on the CD/DVD.
-          if ! [ -e /etc/nixos/configuration.nix ]; then
-            cp ${configClone} /etc/nixos/configuration.nix
-          fi
-       ''}
-      '';
-
-  };
-
-}
diff --git a/nixos/modules/profiles/demo.nix b/nixos/modules/profiles/demo.nix
deleted file mode 100644
index ef6fd77b5f8d..000000000000
--- a/nixos/modules/profiles/demo.nix
+++ /dev/null
@@ -1,13 +0,0 @@
-{ config, pkgs, ... }:
-
-{
-  imports = [ ./graphical.nix ];
-
-  users.extraUsers.demo =
-    { isNormalUser = true;
-      description = "Demo user account";
-      extraGroups = [ "wheel" ];
-      password = "demo";
-      uid = 1000;
-    };
-}
diff --git a/nixos/modules/profiles/docker-container.nix b/nixos/modules/profiles/docker-container.nix
deleted file mode 100644
index 433492b96137..000000000000
--- a/nixos/modules/profiles/docker-container.nix
+++ /dev/null
@@ -1,52 +0,0 @@
-{ config, lib, pkgs, ... }:
-
-with lib;
-
-let
- pkgs2storeContents = l : map (x: { object = x; symlink = "none"; }) l;
-
-in {
-  # Docker image config.
-  imports = [
-    ../installer/cd-dvd/channel.nix
-    ./minimal.nix
-    ./clone-config.nix
-  ];
-
-  # Create the tarball
-  system.build.tarball = import ../../lib/make-system-tarball.nix {
-    inherit (pkgs) stdenv perl xz pathsFromGraph;
-
-    contents = [];
-    extraArgs = "--owner=0";
-
-    # Add init script to image
-    storeContents = [
-      { object = config.system.build.toplevel + "/init";
-        symlink = "/init";
-      }
-    ] ++ (pkgs2storeContents [ pkgs.stdenv ]);
-
-    # Some container managers like lxc need these
-    extraCommands = "mkdir -p proc sys dev";
-  };
-
-  boot.isContainer = true;
-  boot.postBootCommands =
-    ''
-      # After booting, register the contents of the Nix store in the Nix
-      # database.
-      if [ -f /nix-path-registration ]; then
-        ${config.nix.package.out}/bin/nix-store --load-db < /nix-path-registration &&
-        rm /nix-path-registration
-      fi
-
-      # nixos-rebuild also requires a "system" profile
-      ${config.nix.package.out}/bin/nix-env -p /nix/var/nix/profiles/system --set /run/current-system
-    '';
-
-  # Install new init script
-  system.activationScripts.installInitScript = ''
-    ln -fs $systemConfig/init /init
-  '';
-}
diff --git a/nixos/modules/profiles/graphical.nix b/nixos/modules/profiles/graphical.nix
deleted file mode 100644
index fe9851e79a6d..000000000000
--- a/nixos/modules/profiles/graphical.nix
+++ /dev/null
@@ -1,15 +0,0 @@
-# This module defines a NixOS configuration with the Plasma 5 desktop.
-# It's used by the graphical installation CD.
-
-{ config, pkgs, ... }:
-
-{
-  services.xserver = {
-    enable = true;
-    displayManager.sddm.enable = true;
-    desktopManager.plasma5.enable = true;
-    libinput.enable = true; # for touchpad support on many laptops
-  };
-
-  environment.systemPackages = [ pkgs.glxinfo ];
-}
diff --git a/nixos/modules/profiles/hardened.nix b/nixos/modules/profiles/hardened.nix
deleted file mode 100644
index 456538742f51..000000000000
--- a/nixos/modules/profiles/hardened.nix
+++ /dev/null
@@ -1,85 +0,0 @@
-# A profile with most (vanilla) hardening options enabled by default,
-# potentially at the cost of features and performance.
-
-{ config, lib, pkgs, ... }:
-
-with lib;
-
-{
-  boot.kernelPackages = mkDefault pkgs.linuxPackages_hardened;
-
-  security.hideProcessInformation = mkDefault true;
-
-  security.lockKernelModules = mkDefault true;
-
-  security.apparmor.enable = mkDefault true;
-
-  boot.kernelParams = [
-    # Overwrite free'd memory
-    "page_poison=1"
-
-    # Disable legacy virtual syscalls
-    "vsyscall=none"
-
-    # Disable hibernation (allows replacing the running kernel)
-    "nohibernate"
-  ];
-
-  boot.blacklistedKernelModules = [
-    # Obscure network protocols
-    "ax25"
-    "netrom"
-    "rose"
-  ];
-
-  # Restrict ptrace() usage to processes with a pre-defined relationship
-  # (e.g., parent/child)
-  boot.kernel.sysctl."kernel.yama.ptrace_scope" = mkOverride 500 1;
-
-  # Prevent replacing the running kernel image w/o reboot
-  boot.kernel.sysctl."kernel.kexec_load_disabled" = mkDefault true;
-
-  # Restrict access to kernel ring buffer (information leaks)
-  boot.kernel.sysctl."kernel.dmesg_restrict" = mkDefault true;
-
-  # Hide kptrs even for processes with CAP_SYSLOG
-  boot.kernel.sysctl."kernel.kptr_restrict" = mkOverride 500 2;
-
-  # Unprivileged access to bpf() has been used for privilege escalation in
-  # the past
-  boot.kernel.sysctl."kernel.unprivileged_bpf_disabled" = mkDefault true;
-
-  # Disable bpf() JIT (to eliminate spray attacks)
-  boot.kernel.sysctl."net.core.bpf_jit_enable" = mkDefault false;
-
-  # ... or at least apply some hardening to it
-  boot.kernel.sysctl."net.core.bpf_jit_harden" = mkDefault true;
-
-  # A recurring problem with user namespaces is that there are
-  # still code paths where the kernel's permission checking logic
-  # fails to account for namespacing, instead permitting a
-  # namespaced process to act outside the namespace with the
-  # same privileges as it would have inside it.  This is particularly
-  # bad in the common case of running as root within the namespace.
-  #
-  # Setting the number of allowed user namespaces to 0 effectively disables
-  # the feature at runtime.  Attempting to create a user namespace
-  # with unshare will then fail with "no space left on device".
-  boot.kernel.sysctl."user.max_user_namespaces" = mkDefault 0;
-
-  # Raise ASLR entropy for 64bit & 32bit, respectively.
-  #
-  # Note: mmap_rnd_compat_bits may not exist on 64bit.
-  boot.kernel.sysctl."vm.mmap_rnd_bits" = mkDefault 32;
-  boot.kernel.sysctl."vm.mmap_rnd_compat_bits" = mkDefault 16;
-
-  # Allowing users to mmap() memory starting at virtual address 0 can turn a
-  # NULL dereference bug in the kernel into code execution with elevated
-  # privilege.  Mitigate by enforcing a minimum base addr beyond the NULL memory
-  # space.  This breaks applications that require mapping the 0 page, such as
-  # dosemu or running 16bit applications under wine.  It also breaks older
-  # versions of qemu.
-  #
-  # The value is taken from the KSPP recommendations (Debian uses 4096).
-  boot.kernel.sysctl."vm.mmap_min_addr" = mkDefault 65536;
-}
diff --git a/nixos/modules/profiles/headless.nix b/nixos/modules/profiles/headless.nix
deleted file mode 100644
index 67f8d633bab5..000000000000
--- a/nixos/modules/profiles/headless.nix
+++ /dev/null
@@ -1,26 +0,0 @@
-# Common configuration for headless machines (e.g., Amazon EC2
-# instances).
-
-{ config, lib, pkgs, ... }:
-
-with lib;
-
-{
-  sound.enable = false;
-  boot.vesa = false;
-
-  # Don't start a tty on the serial consoles.
-  systemd.services."serial-getty@ttyS0".enable = false;
-  systemd.services."serial-getty@hvc0".enable = false;
-  systemd.services."getty@tty1".enable = false;
-  systemd.services."autovt@".enable = false;
-
-  # Since we can't manually respond to a panic, just reboot.
-  boot.kernelParams = [ "panic=1" "boot.panic_on_fail" ];
-
-  # Don't allow emergency mode, because we don't have a console.
-  systemd.enableEmergencyMode = false;
-
-  # Being headless, we don't need a GRUB splash image.
-  boot.loader.grub.splashImage = null;
-}
diff --git a/nixos/modules/profiles/installation-device.nix b/nixos/modules/profiles/installation-device.nix
deleted file mode 100644
index 506a6ee3eaa8..000000000000
--- a/nixos/modules/profiles/installation-device.nix
+++ /dev/null
@@ -1,84 +0,0 @@
-# Provide a basic configuration for installation devices like CDs.
-{ config, pkgs, lib, ... }:
-
-with lib;
-
-{
-  imports =
-    [ # Enable devices which are usually scanned, because we don't know the
-      # target system.
-      ../installer/scan/detected.nix
-      ../installer/scan/not-detected.nix
-
-      # Allow "nixos-rebuild" to work properly by providing
-      # /etc/nixos/configuration.nix.
-      ./clone-config.nix
-
-      # Include a copy of Nixpkgs so that nixos-install works out of
-      # the box.
-      ../installer/cd-dvd/channel.nix
-    ];
-
-  config = {
-
-    # Enable in installer, even if the minimal profile disables it.
-    services.nixosManual.enable = mkForce true;
-
-    # Show the manual.
-    services.nixosManual.showManual = true;
-
-    # Let the user play Rogue on TTY 8 during the installation.
-    #services.rogue.enable = true;
-
-    # Disable some other stuff we don't need.
-    security.sudo.enable = false;
-
-    # Automatically log in at the virtual consoles.
-    services.mingetty.autologinUser = "root";
-
-    # Some more help text.
-    services.mingetty.helpLine =
-      ''
-
-        The "root" account has an empty password.  ${
-          optionalString config.services.xserver.enable
-            "Type `systemctl start display-manager' to\nstart the graphical user interface."}
-      '';
-
-    # Allow sshd to be started manually through "systemctl start sshd".
-    services.openssh = {
-      enable = true;
-      # Allow password login to the installation, if the user sets a password via "passwd"
-      # It is safe as root doesn't have a password by default and SSH is disabled by default
-      permitRootLogin = "yes";
-    };
-    systemd.services.sshd.wantedBy = mkOverride 50 [];
-
-    # Enable wpa_supplicant, but don't start it by default.
-    networking.wireless.enable = mkDefault true;
-    systemd.services.wpa_supplicant.wantedBy = mkOverride 50 [];
-
-    # Tell the Nix evaluator to garbage collect more aggressively.
-    # This is desirable in memory-constrained environments that don't
-    # (yet) have swap set up.
-    environment.variables.GC_INITIAL_HEAP_SIZE = "100000";
-
-    # Make the installer more likely to succeed in low memory
-    # environments.  The kernel's overcommit heustistics bite us
-    # fairly often, preventing processes such as nix-worker or
-    # download-using-manifests.pl from forking even if there is
-    # plenty of free memory.
-    boot.kernel.sysctl."vm.overcommit_memory" = "1";
-
-    # To speed up installation a little bit, include the complete
-    # stdenv in the Nix store on the CD.
-    system.extraDependencies = with pkgs; [ stdenv stdenvNoCC busybox ];
-
-    # Show all debug messages from the kernel but don't log refused packets
-    # because we have the firewall enabled. This makes installs from the
-    # console less cumbersome if the machine has a public IP.
-    networking.firewall.logRefusedConnections = mkDefault false;
-
-    environment.systemPackages = [ pkgs.vim ];
-  };
-}
diff --git a/nixos/modules/profiles/minimal.nix b/nixos/modules/profiles/minimal.nix
deleted file mode 100644
index e2497d04252e..000000000000
--- a/nixos/modules/profiles/minimal.nix
+++ /dev/null
@@ -1,19 +0,0 @@
-# This module defines a small NixOS configuration.  It does not
-# contain any graphical stuff.
-
-{ config, lib, pkgs, ... }:
-
-with lib;
-
-{
-  environment.noXlibs = mkDefault true;
-
-  # This isn't perfect, but let's expect the user specifies an UTF-8 defaultLocale
-  i18n.supportedLocales = [ (config.i18n.defaultLocale + "/UTF-8") ];
-  services.nixosManual.enable = mkDefault false;
-
-  programs.man.enable = mkDefault false;
-  programs.info.enable = mkDefault false;
-
-  sound.enable = mkDefault false;
-}
diff --git a/nixos/modules/profiles/qemu-guest.nix b/nixos/modules/profiles/qemu-guest.nix
deleted file mode 100644
index a1ec1d45395e..000000000000
--- a/nixos/modules/profiles/qemu-guest.nix
+++ /dev/null
@@ -1,19 +0,0 @@
-# Common configuration for virtual machines running under QEMU (using
-# virtio).
-
-{ config, pkgs, ... }:
-
-{
-  boot.initrd.availableKernelModules = [ "virtio_net" "virtio_pci" "virtio_mmio" "virtio_blk" "virtio_scsi" "9p" "9pnet_virtio" ];
-  boot.initrd.kernelModules = [ "virtio_balloon" "virtio_console" "virtio_rng" ];
-
-  boot.initrd.postDeviceCommands =
-    ''
-      # Set the system time from the hardware clock to work around a
-      # bug in qemu-kvm > 1.5.2 (where the VM clock is initialised
-      # to the *boot time* of the host).
-      hwclock -s
-    '';
-
-  security.rngd.enable = false;
-}
diff --git a/nixos/profiles/all-hardware.nix b/nixos/profiles/all-hardware.nix
new file mode 100644
index 000000000000..f56640f19782
--- /dev/null
+++ b/nixos/profiles/all-hardware.nix
@@ -0,0 +1,57 @@
+# This module enables all hardware supported by NixOS: i.e., all
+# firmware is included, and all devices from which one may boot are
+# enabled in the initrd.  Its primary use is in the NixOS installation
+# CDs.
+
+{ config, pkgs, ... }:
+
+{
+
+  # The initrd has to contain any module that might be necessary for
+  # supporting the most important parts of HW like drives.
+  boot.initrd.availableKernelModules =
+    [ # SATA/PATA support.
+      "ahci"
+
+      "ata_piix"
+
+      "sata_inic162x" "sata_nv" "sata_promise" "sata_qstor"
+      "sata_sil" "sata_sil24" "sata_sis" "sata_svw" "sata_sx4"
+      "sata_uli" "sata_via" "sata_vsc"
+
+      "pata_ali" "pata_amd" "pata_artop" "pata_atiixp" "pata_efar"
+      "pata_hpt366" "pata_hpt37x" "pata_hpt3x2n" "pata_hpt3x3"
+      "pata_it8213" "pata_it821x" "pata_jmicron" "pata_marvell"
+      "pata_mpiix" "pata_netcell" "pata_ns87410" "pata_oldpiix"
+      "pata_pcmcia" "pata_pdc2027x" "pata_qdi" "pata_rz1000"
+      "pata_serverworks" "pata_sil680" "pata_sis"
+      "pata_sl82c105" "pata_triflex" "pata_via"
+      "pata_winbond"
+
+      # SCSI support (incomplete).
+      "3w-9xxx" "3w-xxxx" "aic79xx" "aic7xxx" "arcmsr"
+
+      # USB support, especially for booting from USB CD-ROM
+      # drives.
+      "usb_storage"
+
+      # Firewire support.  Not tested.
+      "ohci1394" "sbp2"
+
+      # Virtio (QEMU, KVM etc.) support.
+      "virtio_net" "virtio_pci" "virtio_blk" "virtio_scsi" "virtio_balloon" "virtio_console"
+
+      # VMware support.
+      "mptspi" "vmw_balloon" "vmwgfx" "vmw_vmci" "vmw_vsock_vmci_transport" "vmxnet3" "vsock"
+
+      # Hyper-V support.
+      "hv_storvsc"
+    ];
+
+  # Include lots of firmware.
+  hardware.enableRedistributableFirmware = true;
+
+  imports =
+    [ ../hardware/network/zydas-zd1211.nix ];
+
+}
diff --git a/nixos/profiles/base.nix b/nixos/profiles/base.nix
new file mode 100644
index 000000000000..39b8553976eb
--- /dev/null
+++ b/nixos/profiles/base.nix
@@ -0,0 +1,53 @@
+# This module defines the software packages included in the "minimal"
+# installation CD.  It might be useful elsewhere.
+
+{ config, lib, pkgs, ... }:
+
+{
+  # Include some utilities that are useful for installing or repairing
+  # the system.
+  environment.systemPackages = [
+    pkgs.w3m-nox # needed for the manual anyway
+    pkgs.testdisk # useful for repairing boot problems
+    pkgs.mssys # for writing Microsoft boot sectors / MBRs
+    pkgs.efibootmgr
+    pkgs.efivar
+    pkgs.parted
+    pkgs.gptfdisk
+    pkgs.ddrescue
+    pkgs.ccrypt
+    pkgs.cryptsetup # needed for dm-crypt volumes
+
+    # Some networking tools.
+    pkgs.fuse
+    pkgs.fuse3
+    pkgs.sshfs-fuse
+    pkgs.socat
+    pkgs.screen
+
+    # Hardware-related tools.
+    pkgs.sdparm
+    pkgs.hdparm
+    pkgs.dmraid
+    pkgs.smartmontools # for diagnosing hard disks
+    pkgs.pciutils
+    pkgs.usbutils
+
+    # Tools to create / manipulate filesystems.
+    pkgs.ntfsprogs # for resizing NTFS partitions
+    pkgs.dosfstools
+    pkgs.xfsprogs.bin
+    pkgs.jfsutils
+    pkgs.f2fs-tools
+
+    # Some compression/archiver tools.
+    pkgs.unzip
+    pkgs.zip
+  ];
+
+  # Include support for various filesystems.
+  boot.supportedFilesystems = [ "btrfs" "reiserfs" "vfat" "f2fs" "xfs" "ntfs" "cifs" ];
+
+  # Configure host id for ZFS to work
+  networking.hostId = lib.mkDefault "8425e349";
+}
diff --git a/nixos/profiles/clone-config.nix b/nixos/profiles/clone-config.nix
new file mode 100644
index 000000000000..77d86f8d7405
--- /dev/null
+++ b/nixos/profiles/clone-config.nix
@@ -0,0 +1,101 @@
+{ config, lib, pkgs, modules, ... }:
+
+with lib;
+
+let
+
+  # Location of the repository on the harddrive
+  nixosPath = toString ../..;
+
+  # Check if the path is from the NixOS repository
+  isNixOSFile = path:
+    let s = toString path; in
+      removePrefix nixosPath s != s;
+
+  # Copy modules given as extra configuration files.  Unfortunately, we
+  # cannot serialized attribute set given in the list of modules (that's why
+  # you should use files).
+  moduleFiles =
+    # FIXME: use typeOf (Nix 1.6.1).
+    filter (x: !isAttrs x && !builtins.isFunction x) modules;
+
+  # Partition module files because between NixOS and non-NixOS files.  NixOS
+  # files may change if the repository is updated.
+  partitionedModuleFiles =
+    let p = partition isNixOSFile moduleFiles; in
+    { nixos = p.right; others = p.wrong; };
+
+  # Path transformed to be valid on the installation device.  Thus the
+  # device configuration could be rebuild.
+  relocatedModuleFiles =
+    let
+      relocateNixOS = path:
+        "<nixpkgs/nixos" + removePrefix nixosPath (toString path) + ">";
+      relocateOthers = null;
+    in
+      { nixos = map relocateNixOS partitionedModuleFiles.nixos;
+        others = []; # TODO: copy the modules to the install-device repository.
+      };
+
+  # A dummy /etc/nixos/configuration.nix in the booted CD that
+  # rebuilds the CD's configuration (and allows the configuration to
+  # be modified, of course, providing a true live CD).  Problem is
+  # that we don't really know how the CD was built - the Nix
+  # expression language doesn't allow us to query the expression being
+  # evaluated.  So we'll just hope for the best.
+  configClone = pkgs.writeText "configuration.nix"
+    ''
+      { config, pkgs, ... }:
+
+      {
+        imports = [ ${toString config.installer.cloneConfigIncludes} ];
+      }
+    '';
+
+in
+
+{
+
+  options = {
+
+    installer.cloneConfig = mkOption {
+      default = true;
+      description = ''
+        Try to clone the installation-device configuration by re-using it's
+        profile from the list of imported modules.
+      '';
+    };
+
+    installer.cloneConfigIncludes = mkOption {
+      default = [];
+      example = [ "./nixos/modules/hardware/network/rt73.nix" ];
+      description = ''
+        List of modules used to re-build this installation device profile.
+      '';
+    };
+
+  };
+
+  config = {
+
+    installer.cloneConfigIncludes =
+      relocatedModuleFiles.nixos ++ relocatedModuleFiles.others;
+
+    boot.postBootCommands =
+      ''
+        # Provide a mount point for nixos-install.
+        mkdir -p /mnt
+
+        ${optionalString config.installer.cloneConfig ''
+          # Provide a configuration for the CD/DVD itself, to allow users
+          # to run nixos-rebuild to change the configuration of the
+          # running system on the CD/DVD.
+          if ! [ -e /etc/nixos/configuration.nix ]; then
+            cp ${configClone} /etc/nixos/configuration.nix
+          fi
+       ''}
+      '';
+
+  };
+
+}
diff --git a/nixos/profiles/demo.nix b/nixos/profiles/demo.nix
new file mode 100644
index 000000000000..ef6fd77b5f8d
--- /dev/null
+++ b/nixos/profiles/demo.nix
@@ -0,0 +1,13 @@
+{ config, pkgs, ... }:
+
+{
+  imports = [ ./graphical.nix ];
+
+  users.extraUsers.demo =
+    { isNormalUser = true;
+      description = "Demo user account";
+      extraGroups = [ "wheel" ];
+      password = "demo";
+      uid = 1000;
+    };
+}
diff --git a/nixos/profiles/docker-container.nix b/nixos/profiles/docker-container.nix
new file mode 100644
index 000000000000..433492b96137
--- /dev/null
+++ b/nixos/profiles/docker-container.nix
@@ -0,0 +1,52 @@
+{ config, lib, pkgs, ... }:
+
+with lib;
+
+let
+ pkgs2storeContents = l : map (x: { object = x; symlink = "none"; }) l;
+
+in {
+  # Docker image config.
+  imports = [
+    ../installer/cd-dvd/channel.nix
+    ./minimal.nix
+    ./clone-config.nix
+  ];
+
+  # Create the tarball
+  system.build.tarball = import ../../lib/make-system-tarball.nix {
+    inherit (pkgs) stdenv perl xz pathsFromGraph;
+
+    contents = [];
+    extraArgs = "--owner=0";
+
+    # Add init script to image
+    storeContents = [
+      { object = config.system.build.toplevel + "/init";
+        symlink = "/init";
+      }
+    ] ++ (pkgs2storeContents [ pkgs.stdenv ]);
+
+    # Some container managers like lxc need these
+    extraCommands = "mkdir -p proc sys dev";
+  };
+
+  boot.isContainer = true;
+  boot.postBootCommands =
+    ''
+      # After booting, register the contents of the Nix store in the Nix
+      # database.
+      if [ -f /nix-path-registration ]; then
+        ${config.nix.package.out}/bin/nix-store --load-db < /nix-path-registration &&
+        rm /nix-path-registration
+      fi
+
+      # nixos-rebuild also requires a "system" profile
+      ${config.nix.package.out}/bin/nix-env -p /nix/var/nix/profiles/system --set /run/current-system
+    '';
+
+  # Install new init script
+  system.activationScripts.installInitScript = ''
+    ln -fs $systemConfig/init /init
+  '';
+}
diff --git a/nixos/profiles/graphical.nix b/nixos/profiles/graphical.nix
new file mode 100644
index 000000000000..fe9851e79a6d
--- /dev/null
+++ b/nixos/profiles/graphical.nix
@@ -0,0 +1,15 @@
+# This module defines a NixOS configuration with the Plasma 5 desktop.
+# It's used by the graphical installation CD.
+
+{ config, pkgs, ... }:
+
+{
+  services.xserver = {
+    enable = true;
+    displayManager.sddm.enable = true;
+    desktopManager.plasma5.enable = true;
+    libinput.enable = true; # for touchpad support on many laptops
+  };
+
+  environment.systemPackages = [ pkgs.glxinfo ];
+}
diff --git a/nixos/profiles/hardened.nix b/nixos/profiles/hardened.nix
new file mode 100644
index 000000000000..456538742f51
--- /dev/null
+++ b/nixos/profiles/hardened.nix
@@ -0,0 +1,85 @@
+# A profile with most (vanilla) hardening options enabled by default,
+# potentially at the cost of features and performance.
+
+{ config, lib, pkgs, ... }:
+
+with lib;
+
+{
+  boot.kernelPackages = mkDefault pkgs.linuxPackages_hardened;
+
+  security.hideProcessInformation = mkDefault true;
+
+  security.lockKernelModules = mkDefault true;
+
+  security.apparmor.enable = mkDefault true;
+
+  boot.kernelParams = [
+    # Overwrite free'd memory
+    "page_poison=1"
+
+    # Disable legacy virtual syscalls
+    "vsyscall=none"
+
+    # Disable hibernation (allows replacing the running kernel)
+    "nohibernate"
+  ];
+
+  boot.blacklistedKernelModules = [
+    # Obscure network protocols
+    "ax25"
+    "netrom"
+    "rose"
+  ];
+
+  # Restrict ptrace() usage to processes with a pre-defined relationship
+  # (e.g., parent/child)
+  boot.kernel.sysctl."kernel.yama.ptrace_scope" = mkOverride 500 1;
+
+  # Prevent replacing the running kernel image w/o reboot
+  boot.kernel.sysctl."kernel.kexec_load_disabled" = mkDefault true;
+
+  # Restrict access to kernel ring buffer (information leaks)
+  boot.kernel.sysctl."kernel.dmesg_restrict" = mkDefault true;
+
+  # Hide kptrs even for processes with CAP_SYSLOG
+  boot.kernel.sysctl."kernel.kptr_restrict" = mkOverride 500 2;
+
+  # Unprivileged access to bpf() has been used for privilege escalation in
+  # the past
+  boot.kernel.sysctl."kernel.unprivileged_bpf_disabled" = mkDefault true;
+
+  # Disable bpf() JIT (to eliminate spray attacks)
+  boot.kernel.sysctl."net.core.bpf_jit_enable" = mkDefault false;
+
+  # ... or at least apply some hardening to it
+  boot.kernel.sysctl."net.core.bpf_jit_harden" = mkDefault true;
+
+  # A recurring problem with user namespaces is that there are
+  # still code paths where the kernel's permission checking logic
+  # fails to account for namespacing, instead permitting a
+  # namespaced process to act outside the namespace with the
+  # same privileges as it would have inside it.  This is particularly
+  # bad in the common case of running as root within the namespace.
+  #
+  # Setting the number of allowed user namespaces to 0 effectively disables
+  # the feature at runtime.  Attempting to create a user namespace
+  # with unshare will then fail with "no space left on device".
+  boot.kernel.sysctl."user.max_user_namespaces" = mkDefault 0;
+
+  # Raise ASLR entropy for 64bit & 32bit, respectively.
+  #
+  # Note: mmap_rnd_compat_bits may not exist on 64bit.
+  boot.kernel.sysctl."vm.mmap_rnd_bits" = mkDefault 32;
+  boot.kernel.sysctl."vm.mmap_rnd_compat_bits" = mkDefault 16;
+
+  # Allowing users to mmap() memory starting at virtual address 0 can turn a
+  # NULL dereference bug in the kernel into code execution with elevated
+  # privilege.  Mitigate by enforcing a minimum base addr beyond the NULL memory
+  # space.  This breaks applications that require mapping the 0 page, such as
+  # dosemu or running 16bit applications under wine.  It also breaks older
+  # versions of qemu.
+  #
+  # The value is taken from the KSPP recommendations (Debian uses 4096).
+  boot.kernel.sysctl."vm.mmap_min_addr" = mkDefault 65536;
+}
diff --git a/nixos/profiles/headless.nix b/nixos/profiles/headless.nix
new file mode 100644
index 000000000000..67f8d633bab5
--- /dev/null
+++ b/nixos/profiles/headless.nix
@@ -0,0 +1,26 @@
+# Common configuration for headless machines (e.g., Amazon EC2
+# instances).
+
+{ config, lib, pkgs, ... }:
+
+with lib;
+
+{
+  sound.enable = false;
+  boot.vesa = false;
+
+  # Don't start a tty on the serial consoles.
+  systemd.services."serial-getty@ttyS0".enable = false;
+  systemd.services."serial-getty@hvc0".enable = false;
+  systemd.services."getty@tty1".enable = false;
+  systemd.services."autovt@".enable = false;
+
+  # Since we can't manually respond to a panic, just reboot.
+  boot.kernelParams = [ "panic=1" "boot.panic_on_fail" ];
+
+  # Don't allow emergency mode, because we don't have a console.
+  systemd.enableEmergencyMode = false;
+
+  # Being headless, we don't need a GRUB splash image.
+  boot.loader.grub.splashImage = null;
+}
diff --git a/nixos/profiles/installation-device.nix b/nixos/profiles/installation-device.nix
new file mode 100644
index 000000000000..fd109e0a1470
--- /dev/null
+++ b/nixos/profiles/installation-device.nix
@@ -0,0 +1,84 @@
+# Provide a basic configuration for installation devices like CDs.
+{ config, pkgs, lib, ... }:
+
+with lib;
+
+{
+  imports =
+    [ # Enable devices which are usually scanned, because we don't know the
+      # target system.
+      ./installer/scan/detected.nix
+      ./installer/scan/not-detected.nix
+
+      # Allow "nixos-rebuild" to work properly by providing
+      # /etc/nixos/configuration.nix.
+      ./clone-config.nix
+
+      # Include a copy of Nixpkgs so that nixos-install works out of
+      # the box.
+      ./installer/cd-dvd/channel.nix
+    ];
+
+  config = {
+
+    # Enable in installer, even if the minimal profile disables it.
+    services.nixosManual.enable = mkForce true;
+
+    # Show the manual.
+    services.nixosManual.showManual = true;
+
+    # Let the user play Rogue on TTY 8 during the installation.
+    #services.rogue.enable = true;
+
+    # Disable some other stuff we don't need.
+    security.sudo.enable = false;
+
+    # Automatically log in at the virtual consoles.
+    services.mingetty.autologinUser = "root";
+
+    # Some more help text.
+    services.mingetty.helpLine =
+      ''
+
+        The "root" account has an empty password.  ${
+          optionalString config.services.xserver.enable
+            "Type `systemctl start display-manager' to\nstart the graphical user interface."}
+      '';
+
+    # Allow sshd to be started manually through "systemctl start sshd".
+    services.openssh = {
+      enable = true;
+      # Allow password login to the installation, if the user sets a password via "passwd"
+      # It is safe as root doesn't have a password by default and SSH is disabled by default
+      permitRootLogin = "yes";
+    };
+    systemd.services.sshd.wantedBy = mkOverride 50 [];
+
+    # Enable wpa_supplicant, but don't start it by default.
+    networking.wireless.enable = mkDefault true;
+    systemd.services.wpa_supplicant.wantedBy = mkOverride 50 [];
+
+    # Tell the Nix evaluator to garbage collect more aggressively.
+    # This is desirable in memory-constrained environments that don't
+    # (yet) have swap set up.
+    environment.variables.GC_INITIAL_HEAP_SIZE = "100000";
+
+    # Make the installer more likely to succeed in low memory
+    # environments.  The kernel's overcommit heustistics bite us
+    # fairly often, preventing processes such as nix-worker or
+    # download-using-manifests.pl from forking even if there is
+    # plenty of free memory.
+    boot.kernel.sysctl."vm.overcommit_memory" = "1";
+
+    # To speed up installation a little bit, include the complete
+    # stdenv in the Nix store on the CD.
+    system.extraDependencies = with pkgs; [ stdenv stdenvNoCC busybox ];
+
+    # Show all debug messages from the kernel but don't log refused packets
+    # because we have the firewall enabled. This makes installs from the
+    # console less cumbersome if the machine has a public IP.
+    networking.firewall.logRefusedConnections = mkDefault false;
+
+    environment.systemPackages = [ pkgs.vim ];
+  };
+}
diff --git a/nixos/profiles/minimal.nix b/nixos/profiles/minimal.nix
new file mode 100644
index 000000000000..e2497d04252e
--- /dev/null
+++ b/nixos/profiles/minimal.nix
@@ -0,0 +1,19 @@
+# This module defines a small NixOS configuration.  It does not
+# contain any graphical stuff.
+
+{ config, lib, pkgs, ... }:
+
+with lib;
+
+{
+  environment.noXlibs = mkDefault true;
+
+  # This isn't perfect, but let's expect the user specifies an UTF-8 defaultLocale
+  i18n.supportedLocales = [ (config.i18n.defaultLocale + "/UTF-8") ];
+  services.nixosManual.enable = mkDefault false;
+
+  programs.man.enable = mkDefault false;
+  programs.info.enable = mkDefault false;
+
+  sound.enable = mkDefault false;
+}
diff --git a/nixos/profiles/qemu-guest.nix b/nixos/profiles/qemu-guest.nix
new file mode 100644
index 000000000000..a1ec1d45395e
--- /dev/null
+++ b/nixos/profiles/qemu-guest.nix
@@ -0,0 +1,19 @@
+# Common configuration for virtual machines running under QEMU (using
+# virtio).
+
+{ config, pkgs, ... }:
+
+{
+  boot.initrd.availableKernelModules = [ "virtio_net" "virtio_pci" "virtio_mmio" "virtio_blk" "virtio_scsi" "9p" "9pnet_virtio" ];
+  boot.initrd.kernelModules = [ "virtio_balloon" "virtio_console" "virtio_rng" ];
+
+  boot.initrd.postDeviceCommands =
+    ''
+      # Set the system time from the hardware clock to work around a
+      # bug in qemu-kvm > 1.5.2 (where the VM clock is initialised
+      # to the *boot time* of the host).
+      hwclock -s
+    '';
+
+  security.rngd.enable = false;
+}
diff --git a/nixos/release.nix b/nixos/release.nix
index cf3fe6abd48c..3bb108688868 100644
--- a/nixos/release.nix
+++ b/nixos/release.nix
@@ -370,7 +370,7 @@ in rec {
 
     tinyContainer = makeClosure ({ pkgs, ... }:
       { boot.isContainer = true;
-        imports = [ modules/profiles/minimal.nix ];
+        imports = [ ./profiles/minimal.nix ];
       });
 
     ec2 = makeClosure ({ pkgs, ... }:
diff --git a/nixos/tests/ec2.nix b/nixos/tests/ec2.nix
index 4ec7e56cc6cb..c8659eaf41a0 100644
--- a/nixos/tests/ec2.nix
+++ b/nixos/tests/ec2.nix
@@ -11,7 +11,7 @@ let
       modules = [
         ../maintainers/scripts/ec2/amazon-image.nix
         ../modules/testing/test-instrumentation.nix
-        ../modules/profiles/qemu-guest.nix
+        ../profiles/qemu-guest.nix
         { ec2.hvm = true;
 
           # Hack to make the partition resizing work in QEMU.
@@ -23,7 +23,7 @@ let
 
           # Needed by nixos-rebuild due to the lack of network
           # access. Mostly copied from
-          # modules/profiles/installation-device.nix.
+          # profiles/installation-device.nix.
           system.extraDependencies =
             with pkgs; [
               stdenv busybox perlPackages.ArchiveCpio unionfs-fuse mkinitcpio-nfs-utils
@@ -148,7 +148,7 @@ in {
         imports = [
           <nixpkgs/nixos/modules/virtualisation/amazon-image.nix>
           <nixpkgs/nixos/modules/testing/test-instrumentation.nix>
-          <nixpkgs/nixos/modules/profiles/qemu-guest.nix>
+          <nixpkgs/nixos/profiles/qemu-guest.nix>
         ];
         environment.etc.testFile = {
           text = "whoa";
diff --git a/nixos/tests/hardened.nix b/nixos/tests/hardened.nix
index cb33b69e7199..6ab6c88e75cb 100644
--- a/nixos/tests/hardened.nix
+++ b/nixos/tests/hardened.nix
@@ -9,7 +9,7 @@ import ./make-test.nix ({ pkgs, ...} : {
     with lib;
     { users.users.alice = { isNormalUser = true; extraGroups = [ "proc" ]; };
       users.users.sybil = { isNormalUser = true; group = "wheel"; };
-      imports = [ ../modules/profiles/hardened.nix ];
+      imports = [ ../profiles/hardened.nix ];
       virtualisation.emptyDiskImages = [ 4096 ];
       boot.initrd.postDeviceCommands = ''
         ${pkgs.dosfstools}/bin/mkfs.vfat -n EFISYS /dev/vdb
diff --git a/nixos/tests/initrd-network.nix b/nixos/tests/initrd-network.nix
index db9f572d3c2f..ef7c7ab8c803 100644
--- a/nixos/tests/initrd-network.nix
+++ b/nixos/tests/initrd-network.nix
@@ -4,7 +4,7 @@ import ./make-test.nix ({ pkgs, ...} : {
   meta.maintainers = [ pkgs.stdenv.lib.maintainers.eelco ];
 
   machine = { config, pkgs, ... }: {
-    imports = [ ../modules/profiles/minimal.nix ];
+    imports = [ ../profiles/minimal.nix ];
     boot.initrd.network.enable = true;
     boot.initrd.network.postCommands =
       ''
diff --git a/nixos/tests/installer.nix b/nixos/tests/installer.nix
index 90ac5b933f32..66b6b51b4ffa 100644
--- a/nixos/tests/installer.nix
+++ b/nixos/tests/installer.nix
@@ -202,8 +202,8 @@ let
           { config, lib, pkgs, ... }:
 
           { imports =
-              [ ../modules/profiles/installation-device.nix
-                ../modules/profiles/base.nix
+              [ ../profiles/installation-device.nix
+                ../profiles/base.nix
                 extraInstallerConfig
               ];
 
diff --git a/nixos/tests/simple.nix b/nixos/tests/simple.nix
index 04d624adcfe9..0f5ed4d85af9 100644
--- a/nixos/tests/simple.nix
+++ b/nixos/tests/simple.nix
@@ -5,7 +5,7 @@ import ./make-test.nix ({ pkgs, ...} : {
   };
 
   machine = { config, pkgs, ... }: {
-    imports = [ ../modules/profiles/minimal.nix ];
+    imports = [ ../profiles/minimal.nix ];
   };
 
   testScript =
diff --git a/nixos/tests/virtualbox.nix b/nixos/tests/virtualbox.nix
index 5574293ba377..9e1b43da0209 100644
--- a/nixos/tests/virtualbox.nix
+++ b/nixos/tests/virtualbox.nix
@@ -88,7 +88,7 @@ let
     cfg = (import ../lib/eval-config.nix {
       system = "i686-linux";
       modules = [
-        ../modules/profiles/minimal.nix
+        ../profiles/minimal.nix
         (testVMConfig vmName vmScript)
       ];
     }).config;
