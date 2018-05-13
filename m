From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] (Installation media) Bootloader artwork refresh
Date: Sun, 13 May 2018 04:23:54 +0000
Message-ID: <33686.rc187788646@nixpkgs.nixlore.dev>
In-Reply-To: <33686.patch.41e7de42de03@nixpkgs.nixlore.dev>
References: <33686@nixpkgs.nixlore.dev> <33686.patch.41e7de42de03@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33686#discussion_r187788646
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/installer/cd-dvd/iso-image.nix b/nixos/modules/installer/cd-dvd/iso-image.nix
> @@ -234,13 +400,45 @@ in
> [...]
> +        The splash image to use in the legacy-boot bootloader.
> +      '';
> +    };
> +
> +    isoImage.grubTheme = mkOption {
> +      # FIXME : use upstream url, obviously.
> +      # FIXME : Probably put in all-packages.
> +      default = pkgs.stdenv.mkDerivation {

can use `fetchzip` to auto-unpack.
