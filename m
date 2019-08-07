From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/gitlab: Add support for secure secrets and more
Date: Wed, 07 Aug 2019 16:36:57 +0000
Message-ID: <66274.rc311651449@nixpkgs.nixlore.dev>
In-Reply-To: <66274.patch.240649a5100f@nixpkgs.nixlore.dev>
References: <66274@nixpkgs.nixlore.dev> <66274.patch.240649a5100f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66274#discussion_r311651449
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

It seems to me that almost all of the code in here can (and should) be taken care of in a declarative way.

- Any password files should already have read permissions for the user that requires them.
- Databases should be provisioned with `services.postgresql.ensureDatabases` and database users with `services.postgresql.ensureUsers`.
- I'm not familiar with `pgsql` extensions, but it seems like maybe there should be a `services.postgresql.ensureExtensions` option...?

I'll also mention that I'm a fan of a `services.foobar.database.createLocally` option to indicate that the sysadmin wants a database provisioned for them.
