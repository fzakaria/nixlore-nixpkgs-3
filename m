From: "FlorianFranzen" <FlorianFranzen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grub: Support 32bit EFI on 64bit platforms
Date: Sat, 26 Jan 2019 16:11:09 +0000
Message-ID: <54625.rc251204116@nixpkgs.nixlore.dev>
In-Reply-To: <54625.rc251203645@nixpkgs.nixlore.dev>
References: <54625@nixpkgs.nixlore.dev> <54625.rc251203645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54625#discussion_r251204116
X-GitHub-Login: FlorianFranzen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/loader/loader.nix b/nixos/modules/system/boot/loader/loader.nix
> @@ -4,6 +4,15 @@ with lib;
> [...]
>      options = {
> +        boot.loader.force32Bit = mkOption {
> +            default = false;
> +            type = types.bool;
> +            description = ''
> +              Whether to force the use of a ia32 boot loader. Only supported by grub.
> +              Can be used to install and run NixOS on 64bit systems with 32bit UEFI.
> +            ''

Yep, damn last minute changes. Fixed and forced.
