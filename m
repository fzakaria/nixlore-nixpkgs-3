From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/hans: init
Date: Sat, 10 Mar 2018 11:33:19 +0000
Message-ID: <36734.rc173619839@nixpkgs.nixlore.dev>
In-Reply-To: <36734.patch.30a56d72db90@nixpkgs.nixlore.dev>
References: <36734@nixpkgs.nixlore.dev> <36734.patch.30a56d72db90@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36734#discussion_r173619839
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/hans.nix b/nixos/modules/services/networking/hans.nix
> @@ -0,0 +1,132 @@
> [...]
> +    };
> +
> +    users.extraUsers = singleton {
> +      name = hansUser;
> +      uid = config.ids.uids.hans;
> +      description = "Hans daemon user";
> +    };
> +    users.extraGroups.hans.gid = config.ids.gids.hans;

Fixed uid/gids should not be required since hans has no persistent files.
