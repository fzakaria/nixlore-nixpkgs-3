From: "mudrii" <mudrii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unable to run nix-shell
Date: Tue, 10 Mar 2020 07:53:14 +0000
Message-ID: <82149.c596950672@nixpkgs.nixlore.dev>
In-Reply-To: <82149@nixpkgs.nixlore.dev>
References: <82149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/82149#issuecomment-596950672
X-GitHub-Login: mudrii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Follow up on the above issue

I just created a brand new VM QEMU/KVM with default nixos installed
I get the same issue.

```
$ git version
git version 2.23.1

$ nix-shell -p git
The program ‘clear’ is currently not installed. It is provided by
several packages. You can install it by typing one of the following:
  nix-env -iA nixos.busybox
  nix-env -iA nixos.ncurses
  nix-env -iA nixos.ncurses5
  nix-env -iA nixos.toybox

$ type clear
clear is /run/current-system/sw/bin/clear

$ ls -la  /run/current-system/sw/bin/clear
lrwxrwxrwx 1 root root 74 Jan  1  1970 /run/current-system/sw/bin/clear -> /nix/store/my5v4x1n5568vgziyc63vmc97nk8ril9-ncurses-6.1-20190112/bin/clear
```

## NixOs Configuration

```
$ grep -v '^$\|^\s*\#' /etc/nixos/configuration.nix                                                                                                                                     [1/424]
{ config, pkgs, ... }:
{                                                   
  imports =
    [ # Include the results of the hardware scan.
      ./hardware-configuration.nix
    ];
  boot.loader.grub.enable = true;
  boot.loader.grub.version = 2;
  boot.loader.grub.device = "/dev/sda"; # or "nodev" for efi only
  networking.hostName = "kvm-nixos"; # Define your hostname.
  networking.enableIPv6 = false;
  networking.useDHCP = false;
  networking.interfaces.ens3.useDHCP = false;
  networking.interfaces.ens3.ipv4.addresses = [ {
    address = "192.168.122.3";
    prefixLength = 24;
  } ];
  networking.defaultGateway = "192.168.122.1";
  networking.nameservers = ["8.8.8.8" "8.8.4.4"];
  time.timeZone = "Asia/Singapore";
  environment.systemPackages = with pkgs; [
    wget
    vim
    commonsCompress
    p7zip
    unzip
    lsof
    tree
    ag
    htop
    atool
    rsync
    gnutls
    mkpasswd
    openssl
    file
  ];
  services.openssh.enable = true;
  users.mutableUsers = false;
  users.users.mudrii = {
    isNormalUser = true;
    home = "/home/mudrii";
    description = "mudrii";
    extraGroups = [ "wheel" ];
    hashedPassword = "$6$ewXNcoQRNG$czTic9vE8CGH.eo4mabZsHVRdmTjtJF4SdDnIK0O/4STgzB5T2nD3Co.dRpVS3/uDD24YUxWrTDy2KRv7m/3N1";
    openssh.authorizedKeys.keys = [ "ssh-rsa AAAAB3NzaC1yc2EAAAADAQABAAABAQC8/tE2+oIwLnCnfzPSTqiZaeW++wUPNW5fOi124eGzWfcnOQGrjuwir3sZDKMS9DLqSTDNtvJ3/EZf6z/MLN/uxUE8lA+aKaSs0yopE7csQ89Aqkvp5fvCpz3BJuZgpxtwebPZyT
c7QRGQWE4lM3fix3aJhfj827bdxA+sCiq8OnNiwYSXrIag1cQigafhLy6tYtCKdWcxzJq2ebGJF2wu2LU0zArb1SAOanhEOXxz0dG1I/7yMDBDC92R287nWpL+BwxuQcDv0xh/sWnViKixKv+B9ewJnz98iQPcg3WmYWe9BYAcaqkbgMqbwfUPqOHhFXmiQWUpOjsni2O6VoiN mudr
ii@nixo"];
    packages = with pkgs; [
      mc
      git
    ];
  };
  programs.bash.shellAliases = {
    la="ls -lha --color=auto --group-directories-first";
    dmesg="dmesg --color=always | less";
    sudo="sudo -i";
    ls="ls --color=auto";
    diff="diff --color=auto";
    vdir="vdir --color=auto";
    grep="grep --color=auto";
    fgrep="fgrep --color=auto";
    egrep="egrep --color=auto";
    mv="mv -i";
    rm="rm -i";
    cp="cp -i";
    exit="clear ; exit";
    ping="ping -c3";
  };
  programs.bash.enableCompletion = true;
  security.sudo.wheelNeedsPassword = false;
  system.stateVersion = "19.09"; # Did you read the comment?
   
  system.autoUpgrade.enable = true;
  system.autoUpgrade.allowReboot = true;
  nixpkgs.config.allowUnfree = true;
}
```

## Metadata

```
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.108, NixOS, 19.09.2222.bcc922cea19 (Loris)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.3`
 - channels(root): `"nixos-19.09.2222.bcc922cea19"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
