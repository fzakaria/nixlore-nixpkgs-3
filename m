From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/gitlab: Add support for secure secrets and more
Date: Wed, 07 Aug 2019 19:28:56 +0000
Message-ID: <66274.rc311725046@nixpkgs.nixlore.dev>
In-Reply-To: <66274.rc311651449@nixpkgs.nixlore.dev>
References: <66274@nixpkgs.nixlore.dev> <66274.rc311651449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66274#discussion_r311725046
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

> Any password files should already have read permissions for the user that requires them.

My intention was to point out operations involving the `passwordFile` should not require `root` privileges, generally speaking.

> The problem is that there's no way, afaict, to create a user with a password in a secure fashion using the existing postgres service options. Maybe the postgres module should provide a way, though?

I'm suggesting that passwords are inferior to socket authentication, so socket authentication should be preferred when provisioning a database locally.

> Same here, as you say, it's not currently possible, but maybe it could be implemented?

From the looks of your code it looks like it could be implemented fairly easily. I believe I've seen extensions provisioned this way in several modules, so I think this would be valuable.

> Yeah, I guess we could introduce a createLocally option and rely on it instead of checking databaseHost.

Some people may wish to provision their own database, or be migrating from an existing install so `createLocally` is nice to have.
