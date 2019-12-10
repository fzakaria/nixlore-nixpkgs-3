From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sway: refactor with a wrapper
Date: Tue, 10 Dec 2019 21:00:55 +0000
Message-ID: <75247.rc356274800@nixpkgs.nixlore.dev>
In-Reply-To: <75247.patch.d467c59825b9@nixpkgs.nixlore.dev>
References: <75247@nixpkgs.nixlore.dev> <75247.patch.d467c59825b9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75247#discussion_r356274800
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/sway.nix b/nixos/modules/programs/sway.nix
> @@ -35,6 +34,17 @@ in {
> [...]
> +      defaultText = "pkgs.sway-unwrapped";
> +      example = literalExample "pkgs.sway";
> +      description = ''
> +        The Sway derivation to use. This can be used to enable
> +        the version with a wrapGAppsHook wrapper (pkgs.sway).
> +      '';
> +    };
> +

Not sure if we need a package option (normally we try to avoid it in cases like this where there are no alternative packages (like e.g. sway-gaps)), but I guess it could become useful if the wrapper has many "use flags" (like `withGAppsWrapper`) and we provide an example.
