From: "4z3" <4z3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] users-groups module: add per-user packages
Date: Fri, 12 May 2017 18:40:01 +0000
Message-ID: <25712.rc116298225@nixpkgs.nixlore.dev>
In-Reply-To: <25712.rc116191260@nixpkgs.nixlore.dev>
References: <25712@nixpkgs.nixlore.dev> <25712.rc116191260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25712#discussion_r116298225
X-GitHub-Login: 4z3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/users-groups.nix b/nixos/modules/config/users-groups.nix
> @@ -568,5 +579,17 @@ in {
> [...]
> +        environment = {
> +          etc = mapAttrs' (name: { packages, ... }: {
> +            name = "per-user-pkgs/${name}";
> +            value.source = pkgs.symlinkJoin {
> +              name = "per-user-pkgs.${name}";
> +              paths = packages;
> +            };
> +          }) cfg.users;

Right. I've added a filter to only create symlinks where packages are defined. Though, I'm not sure about (silently) filtering out system users because it would be counterintuitive in case someone actually tries to define packages for them for some reason. We could add an assertion, but then I wouldn't want to patronize users.
