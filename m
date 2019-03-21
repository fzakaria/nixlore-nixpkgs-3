From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grub: Support 32bit EFI on 64bit platforms
Date: Thu, 21 Mar 2019 23:55:35 +0000
Message-ID: <54625.rc267999225@nixpkgs.nixlore.dev>
In-Reply-To: <54625.rc265830443@nixpkgs.nixlore.dev>
References: <54625@nixpkgs.nixlore.dev> <54625.rc265830443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54625#discussion_r267999225
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/loader/grub/grub.nix b/nixos/modules/system/boot/loader/grub/grub.nix
> @@ -58,14 +62,11 @@ let
> [...]
> -      )) + ":" + (makeSearchPathOutput "bin" "sbin" [
> -        pkgs.mdadm pkgs.utillinux
> -      ]);
> +      path = with pkgs; (makeBinPath (
> +        [ coreutils gnused gnugrep findutils diffutils btrfs-progs utillinux ]
> +        ++ (optional (cfg.efiSupport && (cfg.version == 2)) efibootmgr)
> +        ++ (optionals cfg.useOSProber [ busybox os-prober ])
> +      )) + ":" + (makeSearchPathOutput "bin" "sbin" [ mdadm utillinux ]);

I checked, sbin of `mdadm` and `utillinux` was just a symlink to the `bin` directory, so `makeSearchPathOutput "bin" "sbin" [ mdadm utillinux ] = makeSearchPathOutput "bin" "bin" [ mdadm utillinux ] = makeBinPath [ mdadm utillinux ]`
