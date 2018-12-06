From: "eburimu" <eburimu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] extlinux-conf: fix cross compilation
Date: Thu, 06 Dec 2018 02:59:40 +0000
Message-ID: <51600.c444731237@nixpkgs.nixlore.dev>
In-Reply-To: <51600@nixpkgs.nixlore.dev>
References: <51600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51600#issuecomment-444731237
X-GitHub-Login: eburimu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Could you instead override pkgs here:
> 
> [nixpkgs/nixos/modules/system/boot/loader/generic-extlinux-compatible/default.nix](https://github.com/NixOS/nixpkgs/blob/f17dd04f12a6eccdf613968efca38cfd0edfd2c0/nixos/modules/system/boot/loader/generic-extlinux-compatible/default.nix#L11)
> 
> Line 11 in [f17dd04](/NixOS/nixpkgs/commit/f17dd04f12a6eccdf613968efca38cfd0edfd2c0)
>  builder = import ./extlinux-conf-builder.nix { inherit pkgs; }; 
> 
> So that
> 
> ```
> builder = import ./extlinux-conf-builder.nix { pkgs = pkgs.buildPackages; };
> ```

I tried this and it fails since its called among other places.

```

 2651 [void@fermat:~/nixpkgs.PR]$ fgrep extlinux-conf-builder * -r
 2652 nixos/modules/installer/cd-dvd/sd-image-raspberrypi.nix:  extlinux-conf-builder =
 2653 nixos/modules/installer/cd-dvd/sd-image-raspberrypi.nix:    import ../../system/boot/loader/generic-extlinux-compatible/extlinux-conf-builder.nix {
 2654 nixos/modules/installer/cd-dvd/sd-image-raspberrypi.nix:        ${extlinux-conf-builder} -t 3 -c ${config.system.build.toplevel} -d ./boot
 2655 nixos/modules/installer/cd-dvd/sd-image-aarch64.nix:  extlinux-conf-builder =
 2656 nixos/modules/installer/cd-dvd/sd-image-aarch64.nix:    import ../../system/boot/loader/generic-extlinux-compatible/extlinux-conf-builder.nix {
 2657 nixos/modules/installer/cd-dvd/sd-image-aarch64.nix:        ${extlinux-conf-builder} -t 3 -c ${config.system.build.toplevel} -d ./boot
 2658 nixos/modules/installer/cd-dvd/sd-image-armv7l-multiplatform.nix:  extlinux-conf-builder =
 2659 nixos/modules/installer/cd-dvd/sd-image-armv7l-multiplatform.nix:    import ../../system/boot/loader/generic-extlinux-compatible/extlinux-conf-builder.nix {
 2660 nixos/modules/installer/cd-dvd/sd-image-armv7l-multiplatform.nix:        ${extlinux-conf-builder} -t 3 -c ${config.system.build.toplevel} -d ./boot
 2661 nixos/modules/system/boot/loader/raspberrypi/uboot-builder.nix:    import ../generic-extlinux-compatible/extlinux-conf-builder.nix {
 2662 nixos/modules/system/boot/loader/generic-extlinux-compatible/extlinux-conf-builder.nix:  src = ./extlinux-conf-builder.sh;
 2663 nixos/modules/system/boot/loader/generic-extlinux-compatible/default.nix:  builder = import ./extlinux-conf-builder.nix { pkgs = pkgs.buildPackages; };

```

Let me know if you want to fix all of them.
