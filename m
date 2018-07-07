From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/grub: light grub by default, 150MB closure size reduction
Date: Sat, 07 Jul 2018 22:29:57 +0000
Message-ID: <42793.rc200823723@nixpkgs.nixlore.dev>
In-Reply-To: <42793.rc200823118@nixpkgs.nixlore.dev>
References: <42793@nixpkgs.nixlore.dev> <42793.rc200823118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42793#discussion_r200823723
X-GitHub-Login: grahamc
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

I guess my perspective is the `_light` variant becomes meaningless and overriding an overridden package to disable the override seems really weird.
