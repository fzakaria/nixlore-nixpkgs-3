From: "mkg20001" <mkg20001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/steam: init
Date: Sun, 05 Jul 2020 04:20:57 +0000
Message-ID: <86480.rc449832462@nixpkgs.nixlore.dev>
In-Reply-To: <86480.rc429749673@nixpkgs.nixlore.dev>
References: <86480@nixpkgs.nixlore.dev> <86480.rc429749673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86480#discussion_r449832462
X-GitHub-Login: mkg20001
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

IMO the best way is to add an option for enabling hardware right in this module, so things are cleaner
