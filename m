From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grub: Support 32bit EFI on 64bit platforms
Date: Fri, 15 Mar 2019 02:21:33 +0000
Message-ID: <54625.rc265830443@nixpkgs.nixlore.dev>
In-Reply-To: <54625.patch.e51a8402597b@nixpkgs.nixlore.dev>
References: <54625@nixpkgs.nixlore.dev> <54625.patch.e51a8402597b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54625#discussion_r265830443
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

One nitpicky thing: There's a whole bunch of unnecessary parens here, can be this instead:
```nix
{
  path = with pkgs; makeBinPath (
    [ coreutils gnused gnugrep findutils diffutils btrfs-progs utillinux ]
    ++ optional (cfg.efiSupport && cfg.version == 2) efibootmgr
    ++ optionals cfg.useOSProber [ busybox os-prober ]
  ) + ":" + makeSearchPathOutput "bin" "sbin" [ mdadm utillinux ];
}
```

And considering that there's symlinks from `sbin -> bin` in `mdadm` and `utillinux`, this can be refactored to
```nix
{
  path = with pkgs; makeBinPath (
    [ coreutils gnused gnugrep findutils diffutils btrfs-progs utillinux mdadm utillinux ]
    ++ optional (cfg.efiSupport && cfg.version == 2) efibootmgr
    ++ optionals cfg.useOSProber [ busybox os-prober ]);
}
```
