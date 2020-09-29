From: "aneeshusa" <aneeshusa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/users: Allow mutable shells for declarative users
Date: Tue, 29 Sep 2020 05:18:05 +0000
Message-ID: <41966.rc496415065@nixpkgs.nixlore.dev>
In-Reply-To: <41966.rc433757436@nixpkgs.nixlore.dev>
References: <41966@nixpkgs.nixlore.dev> <41966.rc433757436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41966#discussion_r496415065
X-GitHub-Login: aneeshusa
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

My understanding of nixos/modules/config/update-users-groups.pl is that:
- it always sets the `shell`
- if a given user has a shell set in the NixOS config, that will always be used, overwriting any existing shell
