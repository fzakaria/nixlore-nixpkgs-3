From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/grub: light grub by default, 150MB closure size reduction
Date: Sat, 07 Jul 2018 22:08:38 +0000
Message-ID: <42793.rc200823423@nixpkgs.nixlore.dev>
In-Reply-To: <42793.rc200823082@nixpkgs.nixlore.dev>
References: <42793@nixpkgs.nixlore.dev> <42793.rc200823082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42793#discussion_r200823423
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/loader/grub/grub.nix b/nixos/modules/system/boot/loader/grub/grub.nix
> @@ -9,12 +9,12 @@ let
>    efi = config.boot.loader.efi;
>  
>    realGrub = if cfg.version == 1 then pkgs.grub
> -    else if cfg.zfsSupport then pkgs.grub2.override { zfsSupport = true; }
> +    else if cfg.zfsSupport then pkgs.grub2_light.override { zfsSupport = true; }

Ideally the `grub2_light` variant should be the one used by the NixOS module, so that only the relevant features are enabled, because permuting all the features that might be available through the module as package definitions in `all-packages.nix` would be even more overkill.

Besides (and unrelated) these `grub2.override`s should really be `self.grub2.override` so they can be overridden via overlays.
