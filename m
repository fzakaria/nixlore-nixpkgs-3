From: "ambrop72" <ambrop72@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS cross-compile support
Date: Mon, 17 Nov 2014 19:32:53 +0000
Message-ID: <4963.c63361259@nixpkgs.nixlore.dev>
In-Reply-To: <4963@nixpkgs.nixlore.dev>
References: <4963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4963#issuecomment-63361259
X-GitHub-Login: ambrop72
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So I assumed the nixos really is no different fromnixpkgs with regard to cross compiling, and ended up with this:
``` nix
let
  pkgsFun = import <nixpkgs>;
  pkgsNoParams = pkgsFun {};
  crossSystem = {
    config = "armv6l-unknown-linux-gnueabi";
    bigEndian = false;
    arch = "arm";
    float = "hard";
    fpu = "vfp";
    withTLS = true;
    libc = "glibc";
    platform = pkgsNoParams.platforms.raspberrypi;
    openssl.system = "linux-generic32";
    gcc = {
      arch = "armv6";
      fpu = "vfp";
      float = "softfp";
      abi = "aapcs-linux";
    };
  };
in rec {
  nixos = (import <nixpkgs/nixos>) {
    system = "arm-linux";
    configuration = {
      services.openssh.enable = true;
      services.cron.enable = false;
      fileSystems."/" = {
        device = "/dev/sda1";
        fsType = "ext4";
      };
      boot.loader.grub.enable = false;
      nixpkgs.config = {
        packageOverrides = pkgs: (pkgsFun { inherit crossSystem; });
      };
    };
  };
}
/*
$ nix-build rpi.nix -A nixos.system.crossDrv
these derivations will be built:
  /nix/store/06paxqqkb7icfkry90z1cpya5a0fdasx-unit-script.drv
  /nix/store/0a62kbqqzpvv9d63jfivbjzal7d7kiiq-stage-2-init.sh.drv
  /nix/store/1c7vcv50ikii2bjmrpx2yw4vgbk4lknr-unit-cpufreq.service.drv
  /nix/store/1fs4v81bsiw5clc1zizhlin06ichdmf6-systemd-user.pam.drv
  /nix/store/1ihaizc9i6814z2k9qfwpx4pa3rnv4qd-libXmu-1.1.2.drv
 ...
```
From the names, most of the packages built are native not cross. Only a few are cross:
```
/nix/store/8p3g45iyrc1d39zcja45fsiwmywiyx22-binutils-2.23.1-armv6l-unknown-linux-gnueabi.drv
/nix/store/95bs36z32z35jzlkxl4hz9b7f3pmgz71-nixos-14.11.git.327c158-armv6l-unknown-linux-gnueabi.drv
/nix/store/b84yxhvw1szms3scagqnii2mq3s8l4w9-gcc-4.8.3-armv6l-unknown-linux-gnueabi-stage-static.drv
/nix/store/s7j4hqmlh3igrqb6mv01n0gcys3b541q-gcc-4.8.3-armv6l-unknown-linux-gnueabi-stage-final.drv
/nix/store/zv4m4m06s2rgz9lwyp2dk9qb8xr1js07-glibc-2.19-armv6l-unknown-linux-gnueabi.drv
```
