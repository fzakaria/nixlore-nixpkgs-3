From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/gitea: make use of declarative features where applicable
Date: Sat, 25 May 2019 11:17:35 +0000
Message-ID: <61923.rc287559680@nixpkgs.nixlore.dev>
In-Reply-To: <61923.rc287160555@nixpkgs.nixlore.dev>
References: <61923@nixpkgs.nixlore.dev> <61923.rc287160555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61923#discussion_r287559680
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

> But then we don't need `${cfg.stateDir}/conf`? Or am I missing something here?

```
 	      # If we have a folder or symlink with gitea locales, remove it
		      # And symlink the current gitea locales in place
		      "L+ '${cfg.stateDir}/conf/locale' - - - - ${gitea.out}/locale"
```
So it appears that is where `gitea` looks for locales.
