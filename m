From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/gitea: make use of declarative features where applicable
Date: Fri, 24 May 2019 00:36:41 +0000
Message-ID: <61923.rc287180580@nixpkgs.nixlore.dev>
In-Reply-To: <61923.rc287160555@nixpkgs.nixlore.dev>
References: <61923@nixpkgs.nixlore.dev> <61923.rc287160555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61923#discussion_r287180580
X-GitHub-Login: aanderse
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

@kolaente setting `environment.GITEA_WORK_DIR` in the systemd unit seems to make `gitea` automatically look for the `app.ini` file under `custom/conf/`.
