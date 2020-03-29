From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/pxe: init (WIP, do not merge)
Date: Sun, 29 Mar 2020 18:45:26 +0000
Message-ID: <83443.rc399836908@nixpkgs.nixlore.dev>
In-Reply-To: <83443.patch.f83561564454@nixpkgs.nixlore.dev>
References: <83443@nixpkgs.nixlore.dev> <83443.patch.f83561564454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83443#discussion_r399836908
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/netboot.nix b/nixos/modules/services/networking/netboot.nix
> @@ -0,0 +1,29 @@
> [...]
> +  };
> +
> +  nixos = import (pkgs.path + "/nixos") {
> +    inherit configuration;
> +    # system = ...;
> +  };
> +in
> +  pkgs.symlinkJoin {

I don't think we need the symlinkJoin here:
This is what I am using:
```
  services.pixiecore = let
    nixos = import <nixpkgs/nixos> {
      configuration = { config, pkgs, lib, ... }: with lib; {
        imports = [
          <nixpkgs/nixos/modules/installer/netboot/netboot-minimal.nix>
        ];
        # Some useful options for setting up a new system
        services.mingetty.autologinUser = mkForce "root";
        # Enable sshd which gets disabled by netboot-minimal.nix
        systemd.services.sshd.wantedBy = mkOverride 0 [ "multi-user.target" ];
        # users.users.root.openssh.authorizedKeys.keys = [ ... ];
        # i18n.consoleKeyMap = "de";
      };
    };
    build = nixos.config.system.build;
  in {
    enable = true;
    openFirewall = true;
    mode = "boot";
    kernel = "${build.kernel}/bzImage";
    initrd = "${toString build.netbootRamdisk}/initrd";
    cmdLine = "init=${build.netbootIpxeScript} ${lib.concatStringsSep " " nixos.config.boot.kernelParams} debug";
    dhcpNoBind = true;
  };
```
