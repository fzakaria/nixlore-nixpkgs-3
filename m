From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Using Virtualbox 6 (unstable) in 19.03
Date: Thu, 20 Jun 2019 06:15:59 +0000
Message-ID: <63535.c503891009@nixpkgs.nixlore.dev>
In-Reply-To: <63535@nixpkgs.nixlore.dev>
References: <63535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/63535#issuecomment-503891009
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@fdietze My guess is that you need to make sure to override the virtualbox kernel modules to the unstable version.

I believe the following module works to get a newer version of Virtualbox from nixpkgs unstable (in this case it is virtualbox 6) on a stable nixpkgs (in my case it is 19.03).

```nix
# This module enables virtualbox from nixpkgs-unstable.

{ config, lib, pkgs, ...}:

let
  nixpkgsUnstableSrc = builtins.fetchTarball {
    # nixpkgs-unstable as of 2019/05/30.
    url = "https://github.com/NixOS/nixpkgs/archive/eccb90a2d99.tar.gz";
    sha256 = "0ffa84mp1fgmnqx2vn43q9pypm3ip9y67dkhigsj598d8k1chzzw";
  };

  nixpkgsUnstable = import nixpkgsUnstableSrc {
    config = config.nixpkgs.config; # TODO: You might need to explicity set allowUnfree here?  Dunno if this will work as expected.
  };
in

{
  disabledModules = [
    "virtualisation/virtualbox-host.nix"
  ];

  imports = [
    "${nixpkgsUnstableSrc}/nixos/modules/virtualisation/virtualbox-host.nix"
  ];

  nixpkgs.overlays = [
    (self: super: {
      linuxPackages = super.linuxPackages.extend (kernSelf: kernSuper: {
        virtualbox =
          kernSelf.callPackage
            "${nixpkgsUnstableSrc}/pkgs/os-specific/linux/virtualbox"
            {
              virtualbox = self.virtualboxHardened;
            };
      });

      virtualbox = nixpkgsUnstable.virtualbox;

      virtualboxExtpack = nixpkgsUnstable.virtualboxExtpack;
    })
  ];

  virtualisation.virtualbox.host.enable = true;
  virtualisation.virtualbox.host.enableExtensionPack = true;
  nixpkgs.config.allowUnfree = true;
}
```

`disabledModules` and `imports` are specified because the virtualbox nixos module changed slightly between Virtualbox-5 and Virtualbox-6.  (If the virtualbox nixos module didn't change at all, you could get away without this disabling and re-enabling trick.)

Someone more familiar with how the linux kernel modules work may have a better idea on how to override the Virtualbox linux kernel module.

Also, you may have to update `boot.kernelPackages` to a newer version, as you have done.  I don't think I had to do this when I was playing around with it, but it is possible that newer versions of VirtualBox require newer Linux kernels.  I'm don't remember how `boot.kernelPackages` interacts with `linuxPackages`, so you might need to look into this if the above doesn't work as-is.

Hope this helps.
