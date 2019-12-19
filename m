From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Numerous games crashing on 19.09 exclusively
Date: Thu, 19 Dec 2019 16:38:58 +0000
Message-ID: <75776.c567566085@nixpkgs.nixlore.dev>
In-Reply-To: <75776@nixpkgs.nixlore.dev>
References: <75776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/75776#issuecomment-567566085
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> same wine version as the working one on 19.03

So, if you go back to nixos 19.03, I mean like right now, does it work? Because if it does not, it could be a hardware bug or something else (besides wine) that changed in the 19.09 upgrade.

The first log show pretty clearly (thanks wine) that the crash happens in libvulkan_radeon.so, mesa.
I don't see any relevant error in the other logs, except in total war: warhammer 2, which confirms the same error caused by mesa.

If you can downgrade only mesa and confirm the crash goes away I'd say it's a bug in mesa and should be reported upstream. To do this try installing the 19.03 channel, if you don't have it already:

    $ sudo nix-channel --add https://nixos.org/channels/nixos-19.03 nixos-19.03

then import this expression into your configuration.nix and rebuild
```nix
{ config, lib, pkgs, }:

with lib;

let
  
  oldPkgs = import <nixos-19.03> { };

  makePackage = p: pkgs.buildEnv {
    name = "mesa-drivers+txc-${p.mesa.version}";
    paths =
      [ p.mesa.drivers
        p.libtxc_dxtn_s2tc
      ];
  };

in

{
  hardware.opengl.package   = mkDefault (makePackage oldPkgs);
  hardware.opengl.package32 = mkDefault (makePackage oldPkgs.pkgsi686Linux);
}
```
I have never tried this so I'm not 100% sure this works.
