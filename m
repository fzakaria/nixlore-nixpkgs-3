From: "sugar700" <sugar700@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/caddy: add support for Caddy v2
Date: Mon, 11 May 2020 06:16:49 +0000
Message-ID: <86686.rc422804732@nixpkgs.nixlore.dev>
In-Reply-To: <86686.patch.c5ad189cd533@nixpkgs.nixlore.dev>
References: <86686@nixpkgs.nixlore.dev> <86686.patch.c5ad189cd533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86686#discussion_r422804732
X-GitHub-Login: sugar700
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/caddy.nix b/nixos/modules/services/web-servers/caddy.nix
> @@ -5,6 +5,23 @@ with lib;
> [...]
> +      issuer = {
> +        inherit (cfg) ca email;
> +        module = "acme";
> +      };
> +    }];
> +  };
> +  adaptedConfig = importJSON (pkgs.runCommand "caddy-config-adapted.json" { } ''
> +    ${cfg.package}/bin/caddy adapt --validate \

Actually, thinking about it, I think `caddy adapt` should be sufficient for a syntax check, it shouldn't be additionally validated. The reason being is that validation check may complain about files not existing inside build environment, which seems reasonable to me (for instance, you may not want to keep your certificates in nix store).
