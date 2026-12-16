From: "Guelakais" <Guelakais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/modules/installer/cd-dvd/iso-image: Move config out of bash code
Date: Wed, 16 Dec 2026 19:36:50 +0000
Message-ID: <567389.rc4952014285@nixpkgs.nixlore.dev>
In-Reply-To: <567389.patch.a0afab7a12cc@nixpkgs.nixlore.dev>
References: <567389@nixpkgs.nixlore.dev> <567389.patch.a0afab7a12cc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567389#discussion_r4952014285
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261216193650.-ouKUZ2-fVhGiAfx71WWElxLZfZ0OU2LC20HIGbxL_M@z>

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

Have you considered using the `boot.loader.grub.theme` for setting the theme?
