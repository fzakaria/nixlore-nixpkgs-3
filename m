From: "rawtaz" <rawtaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: open-vm-tools: Shared folders not working
Date: Tue, 11 Sep 2018 15:40:34 +0000
Message-ID: <46529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/46529
X-GitHub-Login: rawtaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
Trying to enable shared folders in a NixOS 18.03 VM running under VMware Fusion 10.1.3 on macOS 10.12.x yields the following in `/var/log/vmware-vmsvc.log`:
~~~
[Sep 11 15:22:27.541] [ warning] [vix] ToolsDaemonTcloMountHGFS: vmhgfs-fuse -> not available
[Sep 11 15:22:27.542] [ message] [vix] ToolsDaemonTcloMountHGFS: no mount point found, create /mnt/hgfs
[Sep 11 15:22:27.543] [ warning] [vix] ToolsDaemonTcloMountHGFS: failed to find mount -> 2
[Sep 11 15:22:27.543] [ message] [vix] ToolsDaemonTcloMountHGFS: returning 20050 2
~~~

After creating the directory `/mnt/hgfs` as requested in the error message above, the problem remains:
~~~
[Sep 11 15:27:43.081] [ warning] [vix] ToolsDaemonTcloMountHGFS: vmhgfs-fuse -> not available
[Sep 11 15:27:43.082] [ warning] [vix] ToolsDaemonTcloMountHGFS: failed to find mount -> 2
[Sep 11 15:27:43.082] [ message] [vix] ToolsDaemonTcloMountHGFS: returning 20050 2
~~~

Along with the error messages in the log file mentioned above, Fusion gives an error message dialog saying "Unable to update run-time folder sharing status: There was an error mounting the Shared Folders filesystem inside the guest operating system".

Manually mounting a shared folder works, see below.

### Steps to reproduce
- Install NixOS 18.03 in a VM running under VMware Fusion 10.1.3 on macOS 10.12.x.
- Configure relevant parts in `/etc/nixos/configuration.nix`, e.g.:
~~~
# Edit this configuration file to define what should be installed on
# your system.  Help is available in the configuration.nix(5) man page
# and in the NixOS manual (accessible by running ‘nixos-help’).

{ config, pkgs, ... }:

{
  imports =
    [ # Include the results of the hardware scan.
      ./hardware-configuration.nix
    ];

  # Use the GRUB 2 boot loader.
  boot.loader.grub.enable = true;
  boot.loader.grub.version = 2;
  # boot.loader.grub.efiSupport = true;
  # boot.loader.grub.efiInstallAsRemovable = true;
  # boot.loader.efi.efiSysMountPoint = "/boot/efi";
  # Define on which hard drive you want to install Grub.
  boot.loader.grub.device = "/dev/sda"; # or "nodev" for efi only

  # networking.hostName = "nixos"; # Define your hostname.
  # networking.wireless.enable = true;  # Enables wireless support via wpa_supplicant.

  # Select internationalisation properties.
  # i18n = {
  #   consoleFont = "Lat2-Terminus16";
  #   consoleKeyMap = "us";
  #   defaultLocale = "en_US.UTF-8";
  # };

  # Set your time zone.
  # time.timeZone = "Europe/Amsterdam";

  # List packages installed in system profile. To search, run:
  # $ nix search wget
  environment.systemPackages = with pkgs; [
    mkpasswd
    vim
    rxvt_unicode
    firefox
  ];

  # Some programs need SUID wrappers, can be configured further or are
  # started in user sessions.
  # programs.bash.enableCompletion = true;
  # programs.mtr.enable = true;
  # programs.gnupg.agent = { enable = true; enableSSHSupport = true; };

  # List services that you want to enable:

  # Enable the OpenSSH daemon.
  services.openssh.enable = true;

  # Open ports in the firewall.
  # networking.firewall.allowedTCPPorts = [ ... ];
  # networking.firewall.allowedUDPPorts = [ ... ];
  # Or disable the firewall altogether.
  # networking.firewall.enable = false;

  # Enable CUPS to print documents.
  # services.printing.enable = true;

  # Enable sound.
  # sound.enable = true;
  # hardware.pulseaudio.enable = true;

  # Enable the X11 windowing system.
  # services.xserver.enable = true;
  # services.xserver.layout = "us";
  # services.xserver.xkbOptions = "eurosign:e";

  # Enable touchpad support.
  # services.xserver.libinput.enable = true;

  # Enable the KDE Desktop Environment.
  # services.xserver.displayManager.sddm.enable = true;
  # services.xserver.desktopManager.plasma5.enable = true;

  # Define a user account. Don't forget to set a password with ‘passwd’.
  users.extraUsers.rawtaz = {
    isNormalUser = true;
    uid = 1000;
    extraGroups = ["wheel"];
  };

  # This value determines the NixOS release with which your system is to be
  # compatible, in order to avoid breaking some software such as database
  # servers. You should change this only after NixOS release notes say you
  # should.
  system.stateVersion = "18.03"; # Did you read the comment?

  services.vmwareGuest.enable = true;
  services.vmwareGuest.headless = true;
  services.xserver.enable = true;
  services.xserver.windowManager.i3.enable = true;
  services.xserver.displayManager.lightdm.enable = true;
}
~~~
- Apply the workaround in #46527 to make the vmwareGuest service start at all.
- Try to enable the Shared Folders feature by enabling the checkbox for it in the VM's settings.
- Notice the error messages mentioned above.

## Technical details
~~~
 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.67, NixOS, 18.03.133192.45f52f765cd (Impala)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.0.4`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`
~~~

## Further comments and workaround
The error messages in the log above says "vmhgfs-fuse -> not available". I'm not sure if that means it doesn't find the `vmhgfs-fuse` binary, or if that binary is reporting an error, but either way, that binary exists and works when one try to mount a shared folder manually:
~~~
# which vmhgfs-fuse
/run/current-system/sw/bin/vmhgfs-fuse

# vmhgfs-fuse .host:/dotfiles /mnt/hgfs

# mount
<snip>
vmhgfs-fuse on /mnt/hgfs type fuse.vmhgfs-fuse (rw,nosuid,nodev,relatime,user_id=0,group_id=0)
~~~

The manually mounted folder works fine. It's just the automatic mounting that doesn't work.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/46529
