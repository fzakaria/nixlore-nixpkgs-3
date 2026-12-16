From: "Guelakais" <Guelakais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/modules/installer/cd-dvd/iso-image: Move config out of bash code
Date: Wed, 16 Dec 2026 19:14:30 +0000
Message-ID: <567389.rc4951701714@nixpkgs.nixlore.dev>
In-Reply-To: <567389.patch.a0afab7a12cc@nixpkgs.nixlore.dev>
References: <567389@nixpkgs.nixlore.dev> <567389.patch.a0afab7a12cc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567389#discussion_r4951701714
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261216191430.k2goyNJzVWa1wWQUIlC74RvibFMn3Y2xhjmevPxSi-c@z>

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

Why do we need bash program logic at this point? Didn't you want out of bash?
