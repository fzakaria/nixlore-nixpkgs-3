From: "lukegb" <lukegb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/users: Allow mutable shells for declarative users
Date: Wed, 25 Nov 2020 15:00:10 +0000
Message-ID: <41966.rc530437215@nixpkgs.nixlore.dev>
In-Reply-To: <41966.rc433757436@nixpkgs.nixlore.dev>
References: <41966@nixpkgs.nixlore.dev> <41966.rc433757436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41966#discussion_r530437215
X-GitHub-Login: lukegb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/users-groups.nix b/nixos/modules/config/users-groups.nix
> @@ -119,7 +119,7 @@ let
>        };
>  
>        shell = mkOption {
> -        type = types.either types.shellPackage types.path;
> +        type = types.nullOr (types.either types.shellPackage types.path);

For what it's worth, this isn't changing the existing behaviour at all, right? It just allows you to additionally explicitly set a user's shell to null which then means NixOS won't touch it.
