From: "talyz" <talyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/gitlab: Add support for secure secrets and more
Date: Wed, 07 Aug 2019 19:09:49 +0000
Message-ID: <66274.rc311717499@nixpkgs.nixlore.dev>
In-Reply-To: <66274.rc311651449@nixpkgs.nixlore.dev>
References: <66274@nixpkgs.nixlore.dev> <66274.rc311651449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66274#discussion_r311717499
X-GitHub-Login: talyz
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

While I do agree that it would be preferable to do everything in a declarative way, I'm not entirely sure this is possible. I'll just reply to the points in the same order:
- I'm not sure what this is in reference to?
- The problem is that there's no way, afaict, to create a user with a password in a secure fashion using the existing postgres service options. Maybe the postgres module should provide a way, though?
- Same here, as you say, it's not currently possible, but maybe it could be implemented?

Yeah, I guess we could introduce a `createLocally` option and rely on it instead of checking `databaseHost`.
