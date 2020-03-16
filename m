From: "D4ndellion" <D4ndellion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Traefik: 1.7.14 -> 2.2.0
Date: Mon, 16 Mar 2020 17:16:19 +0000
Message-ID: <76723.rc393186328@nixpkgs.nixlore.dev>
In-Reply-To: <76723.rc393112548@nixpkgs.nixlore.dev>
References: <76723@nixpkgs.nixlore.dev> <76723.rc393112548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76723#discussion_r393186328
X-GitHub-Login: D4ndellion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/traefik.nix b/nixos/modules/services/web-servers/traefik.nix
> @@ -4,56 +4,111 @@ with lib;
> [...]
>        default = null;
> -      example = literalExample "/path/to/config.toml";
> +      example = literalExample "/path/to/static_config.toml";
>        type = types.nullOr types.path;
>        description = ''
> -        Path to verbatim traefik.toml to use.
> -        (Using that option has precedence over <literal>configOptions</literal>)
> +        Path to traefik's static configuration to use.

Static vs Dynamic configuration is a concept Traefik has. Static being that specific config file. And dynamic being for example a label on a container.
