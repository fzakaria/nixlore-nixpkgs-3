From: "eonpatapon" <eonpatapon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos new install autov@tty1.service fails
Date: Mon, 02 Dec 2019 09:22:52 +0000
Message-ID: <74825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/74825
X-GitHub-Login: eonpatapon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've installed NixOS 19.09 with the minimal ISO. After the install the system boot fine except no tty are available for login.

The service autovt@tty1.service is failing:
```
Dec 02 09:27:08 bonbon systemd[1]: Started Getty on tty1.
Dec 02 09:27:13 bonbon systemd[889]: autovt@tty1.service: Executable /sbin/agetty missing, skipping: No such file or d>
Dec 02 09:27:13 bonbon systemd[1]: autovt@tty1.service: Succeeded.
Dec 02 09:27:13 bonbon systemd[1]: autovt@tty1.service: Service has no hold-off time (RestartSec=0), scheduling restar>
Dec 02 09:27:13 bonbon systemd[1]: autovt@tty1.service: Scheduled restart job, restart counter is at 1.
Dec 02 09:27:13 bonbon systemd[1]: Stopped Getty on tty1.
```
Looks like this service is taken directly from upstream systemd so that explains why it uses the absolute path `/sbin/agetty`

As a workaround I've added to my configuration:

```
  system.activationScripts.getty = ''
    mkdir -p /sbin
    ln -s ${pkgs.utillinux}/sbin/agetty /sbin/agetty
  '';
```

This is my configuration.nix:

```
{ config, pkgs, ... }:
{
  imports =
    [ # Include the results of the hardware scan.
      ./hardware-configuration.nix
    ];
  boot.loader.grub.enable = true;
  boot.loader.grub.version = 2;
  boot.loader.grub.efiSupport = true;
  boot.loader.grub.efiInstallAsRemovable = true;
  boot.loader.grub.device = "nodev";
  
  networking.hostName = "bonbon"; # Define your hostname.
  networking.useDHCP = false;
  networking.interfaces.eno1.useDHCP = true;
  networking.interfaces.wlp2s0.useDHCP = true;
  i18n = {
    consoleFont = "Lat2-Terminus16";
    consoleKeyMap = "us";
    defaultLocale = "en_US.UTF-8";
  };
  time.timeZone = "Europe/Paris";
  environment.systemPackages = with pkgs; [
    vim
  ];
  system.activationScripts.getty = ''
    mkdir -p /sbin
    ln -s ${pkgs.utillinux}/sbin/agetty /sbin/agetty
  '';
  programs.sway.enable = true;
  services.openssh.enable = true;
  sound.enable = true;
  hardware.pulseaudio.enable = true;
  users.users.eon = {
    isNormalUser = true;
    extraGroups = [ "wheel" ]; # Enable ‘sudo’ for the user.
  };
  system.stateVersion = "19.09"; # Did you read the comment?
}
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/74825
