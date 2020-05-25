From: "JohnAZoidberg" <JohnAZoidberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/steam: init
Date: Mon, 25 May 2020 06:19:38 +0000
Message-ID: <86480.rc429749673@nixpkgs.nixlore.dev>
In-Reply-To: <86480.patch.1e98e895fa2c@nixpkgs.nixlore.dev>
References: <86480@nixpkgs.nixlore.dev> <86480.patch.1e98e895fa2c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86480#discussion_r429749673
X-GitHub-Login: JohnAZoidberg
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

Currently this option only adds some udev rules for "Steam hardware such as the Steam Controller, other supported controllers and the HTC Vive".
Therefore it's relatively lightweight, but it might include more changes to the system at a later point.
If somebody wants to play steam they don't necessarily have the hardware and want that configured.

Should we maybe add an option to enable that manually?
