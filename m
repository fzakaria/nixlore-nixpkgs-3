From: "talyz" <talyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/gitlab: Add support for secure secrets and more
Date: Thu, 08 Aug 2019 10:38:25 +0000
Message-ID: <66274.rc311968043@nixpkgs.nixlore.dev>
In-Reply-To: <66274.rc311651449@nixpkgs.nixlore.dev>
References: <66274@nixpkgs.nixlore.dev> <66274.rc311651449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66274#discussion_r311968043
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

I managed to get gitlab up and running using peer authentication and pushed a quick draft using it. The extension stuff is still TBD and I'll probably rebase this to get rid of the old stuff, but still, if you could take a look and see if it aligns with your expectations, that would be great. :)
