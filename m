From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nanod | nixos/nanod: init at 20.0
Date: Sun, 08 Mar 2020 12:51:03 +0000
Message-ID: <80161.rc389366491@nixpkgs.nixlore.dev>
In-Reply-To: <80161.patch.b34ba2f33abd@nixpkgs.nixlore.dev>
References: <80161@nixpkgs.nixlore.dev> <80161.patch.b34ba2f33abd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80161#discussion_r389366491
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/nanod.nix b/nixos/modules/services/networking/nanod.nix
> @@ -0,0 +1,106 @@
> [...]
> +    };
> +  };
> +
> +  config = mkIf cfg.enable {
> +    users.users.nanod = {
> +      name = "nanod";
> +      group = "nanod";
> +      uid = config.ids.uids.nanod;

Please take a look through https://github.com/NixOS/rfcs/blob/master/rfcs/0052-dynamic-ids.md

More points if we can go the `DynamicUser` route, though.
