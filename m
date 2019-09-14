From: "talyz" <talyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/gitlab: Fix state directory permissions, clean up initializers directory
Date: Sat, 14 Sep 2019 09:36:11 +0000
Message-ID: <68721.rc324418978@nixpkgs.nixlore.dev>
In-Reply-To: <68721.rc324418406@nixpkgs.nixlore.dev>
References: <68721@nixpkgs.nixlore.dev> <68721.rc324418406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68721#discussion_r324418978
X-GitHub-Login: talyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/gitlab.nix b/nixos/modules/services/misc/gitlab.nix
> @@ -774,6 +775,10 @@ in {
>  
>            ${pkgs.openssl}/bin/openssl rand -hex 32 > ${cfg.statePath}/gitlab_shell_secret
>  
> +          if [[ -h '${cfg.statePath}/config/database.yml' ]]; then
> +            rm '${cfg.statePath}/config/database.yml'
> +          fi
> +
>            ${if cfg.databasePasswordFile != null then ''

If that's the case, then that's a bug, but I don't have `databasePasswordFile` set and get a `database.yml` anyway (see the else clause of the if expression)
