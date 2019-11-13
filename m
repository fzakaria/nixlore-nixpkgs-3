From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/ttyd: init
Date: Wed, 13 Nov 2019 20:08:00 +0000
Message-ID: <68604.rc345976624@nixpkgs.nixlore.dev>
In-Reply-To: <68604.patch.6b3cc03b4550@nixpkgs.nixlore.dev>
References: <68604@nixpkgs.nixlore.dev> <68604.patch.6b3cc03b4550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68604#discussion_r345976624
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/ttyd.nix b/nixos/modules/services/web-servers/ttyd.nix
> @@ -0,0 +1,191 @@
> [...]
> +        default = null;
> +        description = "SSL certificate file path.";
> +      };
> +
> +      keyFile = mkOption {
> +        type = types.nullOr types.path;
> +        default = null;
> +        description = "SSL key file path.";

This key file should also be private and not end up in the nix store, so I'd also do an `apply` like in `passwordFile` and a similar mention in the description for how to import it insecurely into the nix store.
