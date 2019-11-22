From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Add support for tuxedo-keyboard LED backlighting.
Date: Fri, 22 Nov 2019 09:47:52 +0000
Message-ID: <73885.rc349510846@nixpkgs.nixlore.dev>
In-Reply-To: <73885.patch.b9dd30d02678@nixpkgs.nixlore.dev>
References: <73885@nixpkgs.nixlore.dev> <73885.patch.b9dd30d02678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73885#discussion_r349510846
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/hardware/tuxedo-keyboard.nix b/nixos/modules/hardware/tuxedo-keyboard.nix
> @@ -0,0 +1,30 @@
> [...]
> +#           "tuxedo_keyboard.mode=0"
> +#           "tuxedo_keyboard.brightness=${toString cfg.brightness}"
> +#           "tuxedo_keyboard.color_left=0x${cfg.color}"
> +#         ]; 
> +with lib;
> +
> +let 
> +  # TODO: load tuxedo-keyboard from the kernel Packages

that's solved by loading the tuxedo-keyboard from the `config.boot.kernelPackages` option.
```suggestion
```
