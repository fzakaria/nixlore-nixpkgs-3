From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Aarch64 Netboot
Date: Sat, 25 Nov 2017 17:04:54 +0000
Message-ID: <32031.rc153050058@nixpkgs.nixlore.dev>
In-Reply-To: <32031.rc153049557@nixpkgs.nixlore.dev>
References: <32031@nixpkgs.nixlore.dev> <32031.rc153049557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32031#discussion_r153050058
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/installer/netboot/netboot.nix b/nixos/modules/installer/netboot/netboot.nix
> @@ -18,17 +18,15 @@ with lib;
> [...]
> +  config = rec {
>      # Don't build the GRUB menu builder script, since we don't need it
>      # here and it causes a cyclic dependency.
>      boot.loader.grub.enable = false;
>  
>      # !!! Hack - attributes expected by other modules.
> -    system.boot.loader.kernelFile = "bzImage";
> -    environment.systemPackages = [ pkgs.grub2 pkgs.grub2_efi pkgs.syslinux ];

```
nixos/modules/system/activation/top-level.nix
32:        "${config.system.boot.loader.kernelFile}";
173:    system.boot.loader.kernelFile = mkOption {

nixos/modules/installer/cd-dvd/iso-image.nix
269:    system.boot.loader.kernelFile = "bzImage";

nixos/modules/installer/cd-dvd/system-tarball-sheevaplug.nix
85:  system.boot.loader.kernelFile = "uImage";
153:    { source = config.boot.kernelPackages.kernel + "/" + config.system.boot.loader.kernelFile;
154:      target = "/boot/" + config.system.boot.loader.kernelFile;

nixos/modules/installer/cd-dvd/system-tarball-pc.nix
82:    [ { source = config.boot.kernelPackages.kernel + "/" + config.system.boot.loader.kernelFile;
83:        target = "/boot/" + config.system.boot.loader.kernelFile;

nixos/modules/installer/cd-dvd/system-tarball-fuloong2f.nix
139:    { source = config.boot.kernelPackages.kernel + "/" + config.system.boot.loader.kernelFile;
140:      target = "/boot/" + config.system.boot.loader.kernelFile;
155:  system.boot.loader.kernelFile = "vmlinux";

nixos/modules/installer/netboot/netboot.nix
30:    system.boot.loader.kernelFile = if pkgs.stdenv.system == "aarch64-linux"
90:      kernel ${system.boot.loader.kernelFile} init=${config.system.build.toplevel}/init ${toString config.boot.kernelParams}

nixos/modules/system/boot/loader/generations-dir/generations-dir.nix
62:    system.boot.loader.kernelFile = platform.kernelTarget;

nixos/modules/system/boot/loader/raspberrypi/raspberrypi.nix
46:    system.boot.loader.kernelFile = platform.kernelTarget;
```

I'm not sure I want to take this on in this PR 😅
