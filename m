From: "bobvanderlinden" <bobvanderlinden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] nixuser: declarative user environments
Date: Sat, 27 Jan 2018 12:28:08 +0000
Message-ID: <9250.rc164270846@nixpkgs.nixlore.dev>
In-Reply-To: <9250.patch.585aa6fb5242@nixpkgs.nixlore.dev>
References: <9250@nixpkgs.nixlore.dev> <9250.patch.585aa6fb5242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9250#discussion_r164270846
X-GitHub-Login: bobvanderlinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/installer/tools/nix__-rebuild.sh b/nixos/modules/installer/tools/nix__-rebuild.sh
> @@ -19,73 +31,80 @@ fast=
> [...]
> -    case "$i" in
> -      --help)
> +    case "$i"_@flavour@ in
> +      --help_*)
>          showSyntax
>          ;;
> -      switch|boot|test|build|dry-build|dry-run|dry-activate|build-vm|build-vm-with-bootloader)
> +      switch_*|boot_nixos|login_nixup|test_nixos|build_*|dry-build_nixos|dry-run_*|dry-activate_nixos|build-vm_nixos|build-vm-with-bootloader_nixos|edit_nixos)

Doesn't this (and changes of commandline flags below) break the existing usage of `nixos-rebuild`?
