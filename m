From: "nbp" <nbp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] users-groups module: add per-user packages
Date: Thu, 25 May 2017 14:53:40 +0000
Message-ID: <25712.rc118503728@nixpkgs.nixlore.dev>
In-Reply-To: <25712.patch.f46b3a038f6a@nixpkgs.nixlore.dev>
References: <25712@nixpkgs.nixlore.dev> <25712.patch.f46b3a038f6a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25712#discussion_r118503728
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/users-groups.nix b/nixos/modules/config/users-groups.nix
> @@ -568,5 +579,17 @@ in {
> [...]
>        (mkAliasOptionModule [ "users" "extraGroups" ] [ "users" "groups" ])
> +      {
> +        environment = {
> +          etc = mapAttrs' (name: { packages, ... }: {
> +            name = "per-user-pkgs/${name}";
> +            value.source = pkgs.symlinkJoin {
> +              name = "per-user-pkgs.${name}";
> +              paths = packages;

Why are binaries symlink stored in `/etc` instead of `/var/run` ?
