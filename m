From: "Ralith" <Ralith@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] matrix-synapse: create and connect to local postgresql db
Date: Sat, 04 Nov 2017 02:20:56 +0000
Message-ID: <31223.rc148920632@nixpkgs.nixlore.dev>
In-Reply-To: <31223.patch.fbba0d0ee59a@nixpkgs.nixlore.dev>
References: <31223@nixpkgs.nixlore.dev> <31223.patch.fbba0d0ee59a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31223#discussion_r148920632
X-GitHub-Login: Ralith
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/matrix-synapse.nix b/nixos/modules/services/misc/matrix-synapse.nix
> @@ -591,36 +629,57 @@ in {
> [...]
> +        uid = config.ids.uids."${user}";
>        } ];
>  
>      users.extraGroups = [
> -      { name = "matrix-synapse";
> -        gid = config.ids.gids.matrix-synapse;
> +      { name = group;
> +        gid = config.ids.gids."${group}";

See comment on `uid`.
