From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/grub: light grub by default, 150MB closure size reduction
Date: Sat, 07 Jul 2018 22:03:12 +0000
Message-ID: <42793.rc200823324@nixpkgs.nixlore.dev>
In-Reply-To: <42793.rc200823140@nixpkgs.nixlore.dev>
References: <42793@nixpkgs.nixlore.dev> <42793.rc200823140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42793#discussion_r200823324
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/installer.nix b/nixos/tests/installer.nix
> @@ -232,25 +233,29 @@ let
> [...]
> +              perlPackages.ListCompare
> +              xorg.lndir
> +
> +              # add curl so that rather than seeing the test attempt to download
> +              # curl's tarball, we see what it's trying to download
> +              curl
> +            ] ++ optional (bootLoader == "grub" && grubVersion == 1) pkgs.grub
> +              ++ optionals (bootLoader == "grub" && grubVersion == 2) [ grub2 grub2Efi ];

(also GitHub has an option `Hide whitespace changes`, which does something similar)
