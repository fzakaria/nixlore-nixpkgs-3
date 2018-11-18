From: "andrew-d" <andrew-d@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] syncthing-relay module: init
Date: Sun, 18 Nov 2018 04:49:45 +0000
Message-ID: <50499.rc234429075@nixpkgs.nixlore.dev>
In-Reply-To: <50499.patch.08f24cadaa65@nixpkgs.nixlore.dev>
References: <50499@nixpkgs.nixlore.dev> <50499.patch.08f24cadaa65@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50499#discussion_r234429075
X-GitHub-Login: andrew-d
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

Maybe add an `extraOptions` argument in case someone wants to pass other options?  For example, I use some of the `-nat` options on a relay that I run.
