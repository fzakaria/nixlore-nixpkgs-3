From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: KDE wallet crashes on start (plasma5)
Date: Wed, 08 Apr 2020 06:14:50 +0000
Message-ID: <77290.c610771842@nixpkgs.nixlore.dev>
In-Reply-To: <77290@nixpkgs.nixlore.dev>
References: <77290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/77290#issuecomment-610771842
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Mm, it seems like it's still happening for me.

Just to be sure, here the steps I've taken to verify:

- Clone your nixpkgs at branch fix-77290 (40deb26f3f3d95daf5b047c71a6242bfdeac2fbe)
- Use the configuration listed below to build a vm with `nixos-rebuild -I nixpkgs=/the/local/copy/of/fixed/nixpkgs -I nixos-config=configuration.nix build-vm`
- After the build, copy `result/bin/run-nixos-testing-vm` to the working directory and change the max memory from `384` to `2048`, change the max processor cores from `1` to `4` (otherwise it's too slow to work with)
- Start the VM, login (see default password in config) and check `journalctrl -p warn`
- The error `kwalletd5-wrap dumped core` is still visible in the log

The used configuration
```
$ cat configuration.nix 
# Edit this configuration file to define what should be installed on
# your system.  Help is available in the configuration.nix(5) man page
# and in the NixOS manual (accessible by running ‘nixos-help’).

{ config, pkgs, ... }:

{
  # Use the systemd-boot EFI boot loader.
  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;

  boot.kernelPackages = pkgs.linuxPackages_latest_hardened;

  networking.hostName = "nixos-testing"; # Define your hostname.

  # The global useDHCP flag is deprecated, therefore explicitly set to false here.
  # Per-interface useDHCP will be mandatory in the future, so this generated config
  # replicates the default behaviour.
  networking.useDHCP = false;

  # Set your time zone.
  time.timeZone = "Europe/Amsterdam";

  # List packages installed in system profile. To search, run:
  # $ nix search wget
  environment.systemPackages = with pkgs; [
    vim
    htop
  ];
  
  programs.bash.enableCompletion = true;
  
  # Enable the X11 windowing system.
  services.xserver.enable = true;
  services.xserver.layout = "us";

  # Enable touchpad support.
  services.xserver.libinput.enable = true;

  # Enable the KDE Desktop Environment.
  services.xserver.displayManager.sddm.enable = true;
  services.xserver.desktopManager.plasma5.enable = true;

  # Define a user account. Don't forget to set a password with ‘passwd’.
  users.users.rick = {
    isNormalUser = true;
    home = "/home/rick";
    extraGroups = [ "wheel" "networkmanager" ];
    initialPassword = "rikkert";
  };

  # This value determines the NixOS release with which your system is to be
  # compatible, in order to avoid breaking some software such as database
  # servers. You should change this only after NixOS release notes say you
  # should.
  system.stateVersion = "19.09"; # Did you read the comment?
}
```
Just as a sidenote, on my own system this is an issue because some applications immediately need the wallet to be unlocked. Of course, because the set of applications in the VM is limited (on purpose), it doesn't show the kwallet login screen immediately. However, I'm fairly certain it will show if I'd start a system that needs the keychain unlocked.
