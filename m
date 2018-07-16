From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] (Installation media) Bootloader artwork refresh
Date: Mon, 16 Jul 2018 20:54:40 +0000
Message-ID: <33686.rc202821444@nixpkgs.nixlore.dev>
In-Reply-To: <33686.patch.41e7de42de03@nixpkgs.nixlore.dev>
References: <33686@nixpkgs.nixlore.dev> <33686.patch.41e7de42de03@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33686#discussion_r202821444
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/installer/cd-dvd/iso-image.nix b/nixos/modules/installer/cd-dvd/iso-image.nix
> @@ -76,49 +155,152 @@ let
> [...]
> -    # A variant to boot with verbose logging to the console
> -    cat << EOF > $out/loader/entries/nixos-iso-debug.conf
> -    title NixOS ${config.system.nixos.label}${config.isoImage.appendToMenuLabel} (debug)
> -    linux /boot/${config.system.boot.loader.kernelFile}
> -    initrd /boot/${config.system.boot.loader.initrdFile}
> -    options init=${config.system.build.toplevel}/init ${toString config.boot.kernelParams} loglevel=7
> +    mkdir -p $out/EFI/boot/
> +

trailing whitespace
