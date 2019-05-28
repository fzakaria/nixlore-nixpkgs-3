From: "kolaente" <kolaente@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/gitea: make use of declarative features where applicable
Date: Tue, 28 May 2019 13:42:45 +0000
Message-ID: <61923.rc288110800@nixpkgs.nixlore.dev>
In-Reply-To: <61923.rc287160555@nixpkgs.nixlore.dev>
References: <61923@nixpkgs.nixlore.dev> <61923.rc287160555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61923#discussion_r288110800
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

Ah ok, didn't see that. Normally, it should not be necessary to do this, but since we're not building with `bindata`, that should be fine. Maybe to be changed in another pr.
