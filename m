From: "michaelpj" <michaelpj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/xdg/icons: match XCURSOR_PATH spec
Date: Wed, 18 Sep 2019 16:04:06 +0000
Message-ID: <69031.rc325763188@nixpkgs.nixlore.dev>
In-Reply-To: <69031.patch.b3f4ce351e6e@nixpkgs.nixlore.dev>
References: <69031@nixpkgs.nixlore.dev> <69031.patch.b3f4ce351e6e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69031#discussion_r325763188
X-GitHub-Login: michaelpj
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

This is XDG_DATA_HOME, right? The spec doesn't explicitly mention looking there, although I assume that's an omission.
