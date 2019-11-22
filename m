From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Add support for tuxedo-keyboard LED backlighting.
Date: Fri, 22 Nov 2019 09:45:40 +0000
Message-ID: <73885.rc349509907@nixpkgs.nixlore.dev>
In-Reply-To: <73885.patch.b9dd30d02678@nixpkgs.nixlore.dev>
References: <73885@nixpkgs.nixlore.dev> <73885.patch.b9dd30d02678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73885#discussion_r349509907
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/hardware/tuxedo-keyboard.nix b/nixos/modules/hardware/tuxedo-keyboard.nix
> @@ -0,0 +1,30 @@
> [...]
> +# TODO: re-build for the specific kernel
> +# TODO: I am not quite sure IF a module is still needed here since the configurations here could be set directly without this module. 
> +# 
> +#         boot.kernelParams = [
> +#           "tuxedo_keyboard.mode=0"
> +#           "tuxedo_keyboard.brightness=${toString cfg.brightness}"
> +#           "tuxedo_keyboard.color_left=0x${cfg.color}"
> +#         ];

One advantage of having the options as nixos module options is that if they change, it becomes the module's responsibility to keep track of those and not the user.

The minimum would be to document the options, see next comment.
