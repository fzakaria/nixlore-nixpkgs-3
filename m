From: "srhb" <srhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gitlab: Store secrets in files rather than the store
Date: Thu, 09 Nov 2017 07:29:16 +0000
Message-ID: <31358.rc149882907@nixpkgs.nixlore.dev>
In-Reply-To: <31358.rc149505917@nixpkgs.nixlore.dev>
References: <31358@nixpkgs.nixlore.dev> <31358.rc149505917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31358#discussion_r149882907
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/gitlab.nix b/nixos/modules/services/misc/gitlab.nix
> @@ -598,21 +591,33 @@ in {
> [...]
>          ln -fs ${pkgs.writeText "config.yml" gitlabShellYml} "$GITLAB_SHELL_CONFIG_PATH"
>          ln -fs ${cfg.packages.gitlab-shell}/hooks "$GITLAB_SHELL_HOOKS_PATH"
>          ${cfg.packages.gitlab-shell}/bin/install
>  
>          if [ "${cfg.databaseHost}" = "127.0.0.1" ]; then
>            if ! test -e "${cfg.statePath}/db-created"; then
> -            ${pkgs.sudo}/bin/sudo -u ${pgSuperUser} psql postgres -c "CREATE ROLE ${cfg.databaseUsername} WITH LOGIN NOCREATEDB NOCREATEROLE ENCRYPTED PASSWORD '${cfg.databasePassword}'"
> +            ${pkgs.sudo}/bin/sudo -u ${pgSuperUser} psql postgres -c "CREATE ROLE ${cfg.databaseUsername} WITH LOGIN NOCREATEDB NOCREATEROLE ENCRYPTED PASSWORD '$DBPASSWORD'"

[Section 3.1.2.3 of the bash manual](https://www.gnu.org/software/bash/manual/bash.html#Double-Quotes) on how double quotes work elaborates on this. :)
