From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/grub: light grub by default, 150MB closure size reduction
Date: Sat, 07 Jul 2018 23:05:04 +0000
Message-ID: <42793.rc200824452@nixpkgs.nixlore.dev>
In-Reply-To: <42793.rc200823118@nixpkgs.nixlore.dev>
References: <42793@nixpkgs.nixlore.dev> <42793.rc200823118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42793#discussion_r200824452
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/installer.nix b/nixos/tests/installer.nix
> @@ -232,25 +233,29 @@ let
> [...]
> -                curl
> -              ]
> -              ++ optional (bootLoader == "grub" && grubVersion == 1) pkgs.grub
> -              ++ optionals (bootLoader == "grub" && grubVersion == 2) [ pkgs.grub2 pkgs.grub2_efi ];
> +            system.extraDependencies = let
> +              # This is because the EFI version of grub overrides the base
> +              # version of GRUB 2, so we can't just use pkgs.grub2_efi here.
> +              grub2 = pkgs.grub2_light.override { zfsSupport = grubUseZfs; };

I agree. Ideally the `grub2` package should be the main package and `grub2_full` should be an override of `grub2_light` with all that stuff enabled. In the line here `pkgs.grub2.override` would also work, because `grub2_full` is just `grub2_light` with ZFS support.
