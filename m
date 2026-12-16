From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/modules/installer/cd-dvd/iso-image: Move config out of bash code
Date: Wed, 16 Dec 2026 20:08:28 +0000
Message-ID: <567389.rc4952450198@nixpkgs.nixlore.dev>
In-Reply-To: <567389.rc4951765766@nixpkgs.nixlore.dev>
References: <567389@nixpkgs.nixlore.dev> <567389.rc4951765766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567389#discussion_r4952450198
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/installer/cd-dvd/iso-image.nix b/nixos/modules/installer/cd-dvd/iso-image.nix
> @@ -262,110 +265,200 @@ let
> [...]
>    efiDir =
>      pkgs.runCommand "efi-directory"
>        {
> -        nativeBuildInputs = [ pkgs.buildPackages.grub2_efi ];
> +        nativeBuildInputs = [
> +          pkgs.buildPackages.grub2_efi
> +          pkgs.buildPackages.gettext
> +        ];

*Sure.*
