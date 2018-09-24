From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos: doc: implement #12542
Date: Mon, 24 Sep 2018 20:05:41 +0000
Message-ID: <46193.c424106727@nixpkgs.nixlore.dev>
In-Reply-To: <46193@nixpkgs.nixlore.dev>
References: <46193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46193#issuecomment-424106727
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This config causes an error

```
{ pkgs, ... }:
let
  netboot = import (pkgs.path + "/nixos/lib/eval-config.nix") {
      modules = [
        (pkgs.path + "/nixos/modules/installer/netboot/netboot-minimal.nix")
        module
      ];
    };
    module = {
      boot.supportedFilesystems = [ "zfs" ];
      boot.loader.grub.extraConfig = "
        serial --speed=115200 --unit=0 --word=8 --parity=no --stop=1
        terminal_input console
        terminal_output console
      ";
      boot.kernelParams = [ "console=ttyS0,115200n8" ];
      boot.kernelPackages = pkgs.linuxPackages_4_18;
      boot.zfs.enableUnstable = true;
      services.openssh = {
        enable = true;
        ports = [ 22 ];
        passwordAuthentication = false;
        allowSFTP = true;
        forwardX11 = false;
        startWhenNeeded = true;
      };
    };
in {
  boot.loader.grub.extraEntries = ''
    menuentry "NixOS - Rescue boot" {
      linux ($drive1)/rescue-kernel init=${netboot.config.system.build.toplevel}/init ${toString netboot.config.boot.kernelParams}
      initrd ($drive1)/rescue-initrd
    }
  '';
  boot.loader.grub.extraFiles = {
    "rescue-kernel" = "${netboot.config.system.build.kernel}/bzImage";
    "rescue-initrd" = "${netboot.config.system.build.netbootRamdisk}/initrd";
  };
}

```
