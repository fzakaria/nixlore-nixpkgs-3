From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Add support for burp client/server services
Date: Tue, 01 Mar 2022 20:04:07 +0000
Message-ID: <48762.rc817100774@nixpkgs.nixlore.dev>
In-Reply-To: <48762.patch.8fde142acdb8@nixpkgs.nixlore.dev>
References: <48762@nixpkgs.nixlore.dev> <48762.patch.8fde142acdb8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48762#discussion_r817100774
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/backup/burp.nix b/nixos/modules/services/backup/burp.nix
> @@ -0,0 +1,451 @@
> [...]
> +          Extra configuration for burp client. Contents will be added verbatim to the
> +          configuration file.
> +        '';
> +      };
> +    };
> +  };
> +
> +  config = mkIf cfg.client.enable or cfg.server.enable {

`or` isn't a boolean operator in Nix, check out the [list of operators](https://nixos.org/manual/nix/stable/expressions/language-operators.html). You meant to use `||` here instead. Also needs parenthesis.
