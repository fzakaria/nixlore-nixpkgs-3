From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hydrascale: init at 1.8.2; nixos/hydrascale: init
Date: Wed, 18 Nov 2026 14:00:23 +0000
Message-ID: <569707.rc4615150466@nixpkgs.nixlore.dev>
In-Reply-To: <569707.patch.6592933ca7b7@nixpkgs.nixlore.dev>
References: <569707@nixpkgs.nixlore.dev> <569707.patch.6592933ca7b7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569707#discussion_r4615150466
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261118140023.0WndGGpo8svs7F-1jGIXeok5LYAmBQAoqcxg5m9ex_M@z>

> diff --git a/nixos/modules/services/networking/hydrascale.nix b/nixos/modules/services/networking/hydrascale.nix
> @@ -0,0 +1,120 @@
> [...]
> +      type = lib.types.package;
> +      default = config.services.tailscale.package;
> +      defaultText = lib.literalExpression "config.services.tailscale.package";
> +      description = ''
> +        The Tailscale package whose `tailscaled` and `tailscale` binaries
> +        Hydrascale starts inside each network namespace.
> +      '';
> +    };

Why do we need this option? Can't we just reuse services.tailscale.package directly?
