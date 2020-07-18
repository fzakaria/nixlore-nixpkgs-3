From: "curbengh" <curbengh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/caddy: add support for Caddy v2
Date: Sat, 18 Jul 2020 06:13:36 +0000
Message-ID: <86686.rc456755497@nixpkgs.nixlore.dev>
In-Reply-To: <86686.rc456029746@nixpkgs.nixlore.dev>
References: <86686@nixpkgs.nixlore.dev> <86686.rc456029746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86686#discussion_r456755497
X-GitHub-Login: curbengh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/caddy.nix b/nixos/modules/services/web-servers/caddy.nix
> @@ -5,6 +5,24 @@ with lib;
> [...]
> +      };
> +    }];
> +  };
> +  adaptedConfig = importJSON (pkgs.runCommand "caddy-config-adapted.json" { } ''
> +    ${cfg.package}/bin/caddy adapt \
> +      --config ${configFile} --adapter ${cfg.adapter} > $out
> +  '');
> +  # TODO: validate with `caddy validate`?

to add on, `adapt` validates the input config (check its syntax) by default and will return error 1 when encounter invalid input.
