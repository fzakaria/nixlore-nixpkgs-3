From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/gitlab: Add support for secure secrets and more
Date: Fri, 09 Aug 2019 10:40:48 +0000
Message-ID: <66274.rc312424091@nixpkgs.nixlore.dev>
In-Reply-To: <66274.rc311651449@nixpkgs.nixlore.dev>
References: <66274@nixpkgs.nixlore.dev> <66274.rc311651449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66274#discussion_r312424091
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/gitlab.nix b/nixos/modules/services/misc/gitlab.nix
> @@ -626,46 +891,91 @@ in {
> [...]
> +        ${gitlab-rake}/bin/gitlab-rake gitlab:db:configure GITLAB_ROOT_PASSWORD="$initial_root_password" \
> +                                                           GITLAB_ROOT_EMAIL='${cfg.initialRootEmail}'
> +
> +        ${pkgs.git}/bin/git config --global core.autocrlf "input"
> +      '';
> 
> -          ${pkgs.sudo}/bin/sudo -u ${cfg.user} -H ${gitlab-rake}/bin/gitlab-rake db:schema:load
> +      preStartFullPrivileges = ''

Only suggestion I might have is to save some typing and possibly use `optionalAttrs` on the whole thing, like [this](https://github.com/NixOS/nixpkgs/blob/c0e56afddbcf6002e87a5ab0e8e17f381e3aa9bd/nixos/modules/services/monitoring/zabbix-server.nix#L216). But yeah, exactly what I was thinking. Good stuff :+1:
