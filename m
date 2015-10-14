From: "cstrahan" <cstrahan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't start display-manager.service on LiveCD
Date: Wed, 14 Oct 2015 01:47:01 +0000
Message-ID: <10381.c147901091@nixpkgs.nixlore.dev>
In-Reply-To: <10381@nixpkgs.nixlore.dev>
References: <10381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10381#issuecomment-147901091
X-GitHub-Login: cstrahan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, I thought it was the `kderc` at fault, but it's not.

Here's my `/var/log/X.0.log`: https://gist.github.com/cstrahan/35cdb292c7994e094f72

And (I think) these are the relevant bits:

```
[    14.790] (II) modesetting: Driver for Modesetting Kernel Drivers: kms
[    14.790] (++) using VT number 7

[    14.797] (II) [KMS] drm report modesetting isn't supported.
[    14.797] (WW) Falling back to old probe method for cirrus
[    14.797] (WW) Falling back to old probe method for modesetting
[    14.797] (EE) open /dev/dri/card0: No such file or directory
[    14.797] (EE) Screen 0 deleted because of no matching config section.
[    14.797] (II) UnloadModule: "radeon"
[    14.797] (II) Loading sub module "vbe"
[    14.797] (II) LoadModule: "vbe"
[    14.800] (II) Loading /nix/store/w4nh4907ihcbm0szg6q5n56g5ija5bqh-xorg-server-1.17.2/lib/xorg/modules/libvbe.so
[    14.801] (II) Module vbe: vendor="X.Org Foundation"
[    14.801]    compiled for 1.17.2, module version = 1.1.0
[    14.801]    ABI class: X.Org Video Driver, version 19.0
[    14.801] (II) Loading sub module "int10"
[    14.801] (II) LoadModule: "int10"
[    14.805] (II) Loading /nix/store/w4nh4907ihcbm0szg6q5n56g5ija5bqh-xorg-server-1.17.2/lib/xorg/modules/libint10.so
[    14.806] (II) Module int10: vendor="X.Org Foundation"
[    14.806]    compiled for 1.17.2, module version = 1.0.0
[    14.806]    ABI class: X.Org Video Driver, version 19.0
[    14.806] (II) VESA(0): initializing int10
[    14.807] (EE) VESA(0): V_BIOS address 0x43420 out of range
[    14.807] (II) UnloadModule: "vesa"
[    14.807] (II) UnloadSubModule: "int10"
[    14.807] (II) Unloading int10
[    14.807] (II) UnloadSubModule: "vbe"
[    14.807] (II) Unloading vbe
[    14.807] (EE) Screen(s) found, but none have a usable configuration.
[    14.807] (EE) 
Fatal server error:
[    14.807] (EE) no screens found(EE) 
```

For extra context: this is on my MacBookPro11,5.

@aaronlevin, did you experience anything like this?
