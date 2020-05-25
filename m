From: "sugar700" <sugar700@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/steam: init
Date: Mon, 25 May 2020 10:31:43 +0000
Message-ID: <86480.rc429862569@nixpkgs.nixlore.dev>
In-Reply-To: <86480.rc429749673@nixpkgs.nixlore.dev>
References: <86480@nixpkgs.nixlore.dev> <86480.rc429749673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86480#discussion_r429862569
X-GitHub-Login: sugar700
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/steam.nix b/nixos/modules/programs/steam.nix
> @@ -0,0 +1,27 @@
> [...]
> +      enable = true;
> +      driSupport32Bit = true;
> +    };
> +
> +    # optionally enable 32bit pulseaudio support if pulseaudio is enabled
> +    hardware.pulseaudio.support32Bit = config.hardware.pulseaudio.enable;
> +
> +    hardware.steam-hardware.enable = true;

I think not enabling `steam-hardware` could be fine, but it would make sense to document that enabling `steam` doesn't enable `steam-hardware`.
