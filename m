From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] raspberrypi-uboot: Init
Date: Sun, 08 Apr 2018 11:07:43 +0000
Message-ID: <38342.rc179943970@nixpkgs.nixlore.dev>
In-Reply-To: <38342.patch.0bdd1b9c11d1@nixpkgs.nixlore.dev>
References: <38342@nixpkgs.nixlore.dev> <38342.patch.0bdd1b9c11d1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38342#discussion_r179943970
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/loader/raspberrypi/builder_uboot.nix b/nixos/modules/system/boot/loader/raspberrypi/builder_uboot.nix
> @@ -0,0 +1,58 @@
> [...]
> +        pkgs.ubootRaspberryPi2
> +    else if cfg.version == 3 then
> +      if is64bit then
> +        pkgs.ubootRaspberryPi3_64bit
> +      else
> +        pkgs.ubootRaspberryPi3_32bit
> +    else
> +      throw ("raspberrypi-uboot: unknown version: " ++ cfg.version);

In NixOS configurations, throw shouldn't be used to validate stuff but the `assertions` option.
