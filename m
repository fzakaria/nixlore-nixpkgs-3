From: "kolaente" <kolaente@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/gitea: make use of declarative features where applicable
Date: Thu, 23 May 2019 22:42:39 +0000
Message-ID: <61923.rc287160555@nixpkgs.nixlore.dev>
In-Reply-To: <61923.patch.7145cf224c3e@nixpkgs.nixlore.dev>
References: <61923@nixpkgs.nixlore.dev> <61923.patch.7145cf224c3e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61923#discussion_r287160555
X-GitHub-Login: kolaente
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/gitea.nix b/nixos/modules/services/misc/gitea.nix
> @@ -277,7 +278,35 @@ in
> [...]
> +          ensurePermissions = { "${cfg.database.name}.*" = "ALL PRIVILEGES"; };
> +        }
> +      ];
> +    };
> +
> +    systemd.tmpfiles.rules = [
> +      "d '${cfg.stateDir}' - ${cfg.user} gitea - -"
> +      "d '${cfg.stateDir}/conf' - ${cfg.user} gitea - -"

If you plan on using this to store config, it might be a good idea to either use `'${cfg.stateDir}/custom/conf'` or make sure Gitea takes the config file from `'${cfg.stateDir}/conf'` and does not look in `./custom/conf`. (That would need the cli flag `-c <path-to-config>` when running Gitea)
