From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixUnstable: error - disabled experimental feature
Date: Tue, 18 Feb 2020 16:11:38 +0000
Message-ID: <80332.c587540348@nixpkgs.nixlore.dev>
In-Reply-To: <80332@nixpkgs.nixlore.dev>
References: <80332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/80332#issuecomment-587540348
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@edolstra reproduced in virtual machine:
```
/etc/nixos/configuration.nix

{ config, pkgs, ... }:
{
  imports = [
    ./hardware-configuration.nix
  ];
  boot.loader.grub.enable = true;
  boot.loader.grub.version = 2;
  boot.loader.grub.device = "/dev/sda";
  networking.hostName = "nixos-test";
  networking.useDHCP = false;
  networking.interfaces.ens32.useDHCP = true;
  environment.systemPackages = with pkgs; [
    wget mc htop
  ];
  nix = {
    gc.automatic = false;
    optimise.automatic = true;
    readOnlyStore = true;
    useSandbox = true;
    package = pkgs.nixUnstable;
    extraOptions = ''
      experimental-features = nix-command
    '';
    nixPath = [
      "nixpkgs=/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs"
      "nixos-config=/etc/nixos/configuration.nix"
      "/nix/var/nix/profiles/per-user/root/channels"
    ];
  };
  services.openssh.enable = true;
  networking.firewall.enable = false;
  users.users.test = {
    isNormalUser = true;
    extraGroups = [ "wheel" ];
  };
  system.stateVersion = "20.03";
}
```
```
sudo nix-channel --list
nixos https://nixos.org/channels/nixos-unstable-small
```

```
 nix-info -m
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.20, NixOS, 20.09pre213757.1e0222cd1f6 (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.4pre7250_94c93437`
 - channels(root): `"nixos-20.09pre213757.1e0222cd1f6"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`
```
