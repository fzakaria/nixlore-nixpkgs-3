From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/modules/installer/cd-dvd/iso-image: Move config out of bash code
Date: Wed, 16 Dec 2026 19:55:52 +0000
Message-ID: <567389.rc4952280686@nixpkgs.nixlore.dev>
In-Reply-To: <567389.rc4951701714@nixpkgs.nixlore.dev>
References: <567389@nixpkgs.nixlore.dev> <567389.rc4951701714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567389#discussion_r4952280686
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/installer/cd-dvd/iso-image.nix b/nixos/modules/installer/cd-dvd/iso-image.nix
> @@ -262,110 +265,200 @@ let
> [...]
> +      # line. We need this to allow the nixos iso to be booted from grub directly.
> +      if [ ''${iso_path} ] ; then
> +        set isoboot="findiso=''${iso_path}"
> +      fi
> +
> +      #
> +      # Menu entries
> +      #

This is not Bash, these are GRUB shell commands.

What I wanted *out of bash* is the config generation. Which if you look at the original code, was run through one big `cat` within the bash code executed to build the `efiDir` derivation.
