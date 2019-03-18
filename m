From: "FlorianFranzen" <FlorianFranzen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grub: Support 32bit EFI on 64bit platforms
Date: Mon, 18 Mar 2019 09:45:21 +0000
Message-ID: <54625.rc266359352@nixpkgs.nixlore.dev>
In-Reply-To: <54625.rc265830443@nixpkgs.nixlore.dev>
References: <54625@nixpkgs.nixlore.dev> <54625.rc265830443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54625#discussion_r266359352
X-GitHub-Login: FlorianFranzen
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

The reason to change this line in the first place was to make the expression more readable, so you should be nitpicky about the result.

I am not sure about the implications of no longer including the ```sbin``` folder of ```mdadm``` and ```utillinux``` in the path, so I will just take your word for it, as I lack the time for testing at the moment.

Please see the latest version of the patch for the result.
