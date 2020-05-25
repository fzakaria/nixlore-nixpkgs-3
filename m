From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/steam: init
Date: Mon, 25 May 2020 08:22:34 +0000
Message-ID: <86480.rc429800621@nixpkgs.nixlore.dev>
In-Reply-To: <86480.rc429749673@nixpkgs.nixlore.dev>
References: <86480@nixpkgs.nixlore.dev> <86480.rc429749673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86480#discussion_r429800621
X-GitHub-Login: Atemu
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

Well, you already have this option and can enable it manually.   

I think it shouldn't be enabled by this Nixopt though for the reasons you mentioned.  
if a users searches the Nixopts for `steam`, they'll find this harwdare option aswell and can then decide whether they want it or not.
