From: "samdroid-apps" <samdroid-apps@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] add plotinus and module
Date: Wed, 14 Feb 2018 20:15:29 +0000
Message-ID: <34919.rc168297384@nixpkgs.nixlore.dev>
In-Reply-To: <34919.rc168009599@nixpkgs.nixlore.dev>
References: <34919@nixpkgs.nixlore.dev> <34919.rc168009599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34919#discussion_r168297384
X-GitHub-Login: samdroid-apps
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/plotinus.nix b/nixos/modules/programs/plotinus.nix
> @@ -0,0 +1,32 @@
> [...]
> +
> +  ###### implementation
> +
> +  config = mkIf cfg.enable {
> +
> +    environment.variables.XDG_DATA_DIRS = [ "${pkgs.plotinus}/share/gsettings-schemas/plotinus-0.2.0" ];
> +    environment.variables.GTK3_MODULES = [ "${pkgs.plotinus}/lib/libplotinus.so" ];
> +  };

That link doesn't seem to take me to any specific section.  I assume you meant the "14.4. New modules" section?
