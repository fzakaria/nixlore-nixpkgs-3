From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/firewall: merge global and interface specific rules
Date: Sun, 18 Nov 2018 22:32:44 +0000
Message-ID: <50625.rc234465379@nixpkgs.nixlore.dev>
In-Reply-To: <50625.patch.80e057382312@nixpkgs.nixlore.dev>
References: <50625@nixpkgs.nixlore.dev> <50625.patch.80e057382312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50625#discussion_r234465379
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/firewall.nix b/nixos/modules/services/networking/firewall.nix
> @@ -508,14 +508,12 @@ in
>        };
>  
>        interfaces = mkOption {
> -        default = {
> -          default = mapAttrs (name: value: cfg."${name}") commonOptions;
> -        };
> +        default = { };
>          type = with types; attrsOf (submodule [ { options = commonOptions; } ]);

You have to set the defaults from within the module, like this:

```nix
submodule {
  options = commonOptions;
  config = mapAttrs (name: value: mkOptionDefault cfg.${name}) commonOptions;
}
```
