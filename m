From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/modules/installer/cd-dvd/iso-image: Move config out of bash code
Date: Wed, 16 Dec 2026 20:06:39 +0000
Message-ID: <567389.rc4952426684@nixpkgs.nixlore.dev>
In-Reply-To: <567389.rc4952014285@nixpkgs.nixlore.dev>
References: <567389@nixpkgs.nixlore.dev> <567389.rc4952014285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567389#discussion_r4952426684
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/installer/cd-dvd/iso-image.nix b/nixos/modules/installer/cd-dvd/iso-image.nix
> @@ -262,110 +265,200 @@ let
> [...]
> +  + (
> +    if config.isoImage.grubTheme != null then
> +      ''
> +        # Sets theme.
> +        set theme=($root)/EFI/BOOT/grub-theme/theme.txt
> +        # Load theme fonts
> +        ''${loadFontsCalls}
> +      ''

1. Wrong theme, installer uses `isoImage.grubTheme`.
2. `loadFontsCalls` gets replaced later by the `loadfont` calls for any fonts in `isoImage.grubTheme`, generated via shell code in `efiDir`.
