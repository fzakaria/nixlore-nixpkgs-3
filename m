From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/xdg/icons: match XCURSOR_PATH spec
Date: Wed, 18 Sep 2019 17:25:06 +0000
Message-ID: <69031.rc325799090@nixpkgs.nixlore.dev>
In-Reply-To: <69031.rc325763188@nixpkgs.nixlore.dev>
References: <69031@nixpkgs.nixlore.dev> <69031.rc325763188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69031#discussion_r325799090
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/xdg/icons.nix b/nixos/modules/config/xdg/icons.nix
> @@ -19,9 +19,15 @@ with lib;
> [...]
> -    };
> +    environment.profileRelativeSessionVariables.XCURSOR_PATH = [
> +      "/share/icons"
> +      "/share/pixmaps"
> +    ];
> +
> +    environment.sessionVariables.XCURSOR_PATH = [
> +      "$HOME/.local/share/icons"

How could patching xcursor work? You'd have to give xcursor `config.environment.profiles` and changing them would cause a mass rebuild.
