From: "rawtaz" <rawtaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: open-vm-tools: /etc/os-release is too large
Date: Tue, 11 Sep 2018 15:12:51 +0000
Message-ID: <46527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/46527
X-GitHub-Login: rawtaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
The `vmwareGuest` service fails to start, giving the following error messages in ``/var/log/vmware-vmsvc.log``:
~~~
[Sep 11 14:50:09.578] [ warning] [vmsvc] HostinfoReadDistroFile: input buffer too small
[Sep 11 14:50:09.578] [ warning] [vmsvc] HostinfoOSData: Error: no distro file found
[Sep 11 14:50:09.578] [ warning] [guestinfo] Failed to get OS info.
~~~

### Steps to reproduce
- Install a fresh copy of NixOS 18.03 in a VM under VMware Fusion 10.1.3 on macOS 10.12.x.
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
Based on the code in https://github.com/vmware/open-vm-tools/blob/3a0205478e242bd672356d4eab6272d3b901fe6e/open-vm-tools/lib/misc/hostinfoPosix.c#L932 it seems that the contents of the file `/etc/os-release`, which is scanned by `open-vm-tools`, is simply too large:
~~~
NAME=NixOS
ID=nixos
VERSION="18.03.133192.45f52f765cd (Impala)"
VERSION_CODENAME=impala
VERSION_ID="18.03.133192.45f52f765cd"
PRETTY_NAME="NixOS 18.03.133192.45f52f765cd (Impala)"
HOME_URL="https://nixos.org/"
SUPPORT_URL="https://nixos.org/nixos/support.html"
BUG_REPORT_URL="https://github.com/NixOS/nixpkgs/issues"
~~~

I tested that by creating a file `/etc/release` (which is also scanned by `open-vm-tools`), with only part of the contents:
~~~
NAME=NixOS
ID=nixos
VERSION="18.03.133192.45f52f765cd (Impala)"
VERSION_CODENAME=impala
VERSION_ID="18.03.133192.45f52f765cd"
PRETTY_NAME="NixOS 18.03.133192.45f52f765cd (Impala)"
~~~

After a few seconds, when the `vmwareGuest` service tries to start again, there's only one of the previously three error messages in ``/var/log/vmware-vmsvc.log``:
~~~
[Sep 11 14:50:09.578] [ warning] [vmsvc] HostinfoReadDistroFile: input buffer too small
~~~

The `vmwareGuest` service started, the above error message is for the still remaining and too large `/etc/os-release` file (to verify, let the contents of `/etc/release` be identical to that of `/etc/os-release` and notice that the other error messages comes back in the log file).

---
GitHub: https://github.com/NixOS/nixpkgs/issues/46527
