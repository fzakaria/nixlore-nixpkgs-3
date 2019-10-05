From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/theming: init
Date: Sat, 05 Oct 2019 18:05:56 +0000
Message-ID: <70276.rc331756033@nixpkgs.nixlore.dev>
In-Reply-To: <70276.rc331701192@nixpkgs.nixlore.dev>
References: <70276@nixpkgs.nixlore.dev> <70276.rc331701192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70276#discussion_r331756033
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/theming.nix b/nixos/modules/config/theming.nix
> @@ -0,0 +1,379 @@
> [...]
> +            Icons = icons;
> +          };
> +
> +        environment.variables.QT_QPA_PLATFORMTHEME = "kde";
> +      })
> +    )
> +
> +    (mkIf (theme == "adwaita") {

I'd prefer if we could keep the PR smaller and not have any defaults like that yet.
Things like this aren't managed declaratively yet, so it might make the feature more difficult to land.
