From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] syncthing-relay module: init
Date: Mon, 19 Nov 2018 00:36:53 +0000
Message-ID: <50499.rc234471226@nixpkgs.nixlore.dev>
In-Reply-To: <50499.rc234429075@nixpkgs.nixlore.dev>
References: <50499@nixpkgs.nixlore.dev> <50499.rc234429075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50499#discussion_r234471226
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/syncthing-relay.nix b/nixos/modules/services/networking/syncthing-relay.nix
> @@ -0,0 +1,112 @@
> [...]
> +    perSessionRateBps = mkOption {
> +      type = types.nullOr types.ints.positive;
> +      default = null;
> +      description = ''
> +        Per session bandwidth rate limit in bytes per second.
> +      '';
> +    };
> +  };

Oh boy, conventions. I would have named this `extraArgs` or `extraArguments`, but `extraOptions` is clearly more often used, so I think that's fine then.

I really want to create some fixed guidelines for stuff like this (along with `config/configFile`, `openPorts/openFirewall`, `extraConfig/appendConfig`, etc.)
