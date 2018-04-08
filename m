From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] raspberrypi-uboot: Init
Date: Sun, 08 Apr 2018 11:06:15 +0000
Message-ID: <38342.rc179943928@nixpkgs.nixlore.dev>
In-Reply-To: <38342.patch.5a2aea065678@nixpkgs.nixlore.dev>
References: <38342@nixpkgs.nixlore.dev> <38342.patch.5a2aea065678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38342#discussion_r179943928
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/loader/raspberrypi/raspberrypi.nix b/nixos/modules/system/boot/loader/raspberrypi/raspberrypi.nix
> @@ -16,28 +16,80 @@ let
> [...]
> +          example = 10;
> +          type = types.int;
> +          description = ''
> +            Maximum number of configurations in the boot menu.
> +          '';
> +        };
> +
> +        startx = mkOption {

I think a generic solution to set any possible configuration option would be better instead of just these two. E.g. either make it an option set like:
````
boot.loader.raspberryPi.firmwareConfig = { start_x = 1; arm_freq = 950; }
````
or just as plain text:
````
boot.loader.raspberryPi.firmwareConfig = ''
  arm_freq=950
'';
````
