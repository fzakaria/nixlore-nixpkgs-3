From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] clight: init
Date: Tue, 16 Jul 2019 20:32:51 +0000
Message-ID: <64309.rc304106155@nixpkgs.nixlore.dev>
In-Reply-To: <64309.patch.7c8ea897be91@nixpkgs.nixlore.dev>
References: <64309@nixpkgs.nixlore.dev> <64309.patch.7c8ea897be91@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64309#discussion_r304106155
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/clight.nix b/nixos/modules/services/x11/clight.nix
> @@ -0,0 +1,112 @@
> [...]
> +  clightConf = {
> +    inherit (config.location) latitude longitude;
> +    gamma_temp = with cfg.temperature; [ day night ];
> +  } // cfg.settings;
> +
> +  clightConfFile = pkgs.writeText "clight.conf"
> +    (concatStringsSep "\n" (mapAttrsToList
> +      (name: value: "${toConf { isAttr = true; } name} = ${toConf {} value};")

I'd just do `"${toString name} = ${toConf value}"` and get rid of the `isAttr` thing.
