From: "Ralith" <Ralith@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] matrix-synapse: create and connect to local postgresql db
Date: Sat, 04 Nov 2017 02:15:12 +0000
Message-ID: <31223.rc148920503@nixpkgs.nixlore.dev>
In-Reply-To: <31223.patch.fbba0d0ee59a@nixpkgs.nixlore.dev>
References: <31223@nixpkgs.nixlore.dev> <31223.patch.fbba0d0ee59a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31223#discussion_r148920503
X-GitHub-Login: Ralith
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/matrix-synapse.nix b/nixos/modules/services/misc/matrix-synapse.nix
> @@ -4,9 +4,21 @@ with lib;
> [...]
> +  user = "matrix-synapse";
> +  group = user;
> +  usePostgresql = cfg.database_type == "psycopg2";
>    logConfigFile = pkgs.writeText "log_config.yaml" cfg.logConfig;
>    mkResource = r: ''{names: ${builtins.toJSON r.names}, compress: ${boolToString r.compress}}'';
>    mkListener = l: ''{port: ${toString l.port}, bind_address: "${l.bind_address}", type: ${l.type}, tls: ${boolToString l.tls}, x_forwarded: ${boolToString l.x_forwarded}, resources: [${concatStringsSep "," (map mkResource l.resources)}]}'';
> +  # TODO: finish this and put it in lib somewhere
> +  toYaml = value:

Isn't yaml a superset of JSON? That's how we're getting away with `toJSON` elsewhere.
