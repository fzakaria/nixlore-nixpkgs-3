From: "sugar700" <sugar700@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/caddy: add support for Caddy v2
Date: Thu, 16 Jul 2020 19:38:24 +0000
Message-ID: <86686.rc456029746@nixpkgs.nixlore.dev>
In-Reply-To: <86686.patch.c5ad189cd533@nixpkgs.nixlore.dev>
References: <86686@nixpkgs.nixlore.dev> <86686.patch.c5ad189cd533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86686#discussion_r456029746
X-GitHub-Login: sugar700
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

I don't think we actually want `caddy validate` as I mentioned earlier (mostly because it verifies paths exist, and it's reasonable that they may not exist in build environment due to being outside nix store).

```suggestion
```
