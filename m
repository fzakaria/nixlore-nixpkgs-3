From: "jokogr" <jokogr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Traefik: 1.7.14 -> 2.2.0
Date: Sun, 12 Apr 2020 20:52:16 +0000
Message-ID: <76723.rc407250761@nixpkgs.nixlore.dev>
In-Reply-To: <76723.rc404637696@nixpkgs.nixlore.dev>
References: <76723@nixpkgs.nixlore.dev> <76723.rc404637696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76723#discussion_r407250761
X-GitHub-Login: jokogr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/traefik.nix b/nixos/modules/services/web-servers/traefik.nix
> @@ -4,56 +4,111 @@ with lib;
> [...]
>        } ''
>          remarshal -if json -of toml \
> -          < ${pkgs.writeText "config.json" (builtins.toJSON cfg.configOptions)} \
> +          < ${pkgs.writeText "dynamic_config.json" (builtins.toJSON cfg.dynamicConfigOptions)} \
> +          > $out
> +      ''
> +    else cfg.dynamicConfigFile;
> +  recursiveMerge = attrList:

I wasn't aware of it, it looks indeed similar, thanks!
