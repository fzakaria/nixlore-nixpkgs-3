From: "nbp" <nbp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: Add nixpkgs.pkgs option
Date: Tue, 30 Jan 2018 07:34:36 +0000
Message-ID: <33700.rc164659581@nixpkgs.nixlore.dev>
In-Reply-To: <33700.rc164538542@nixpkgs.nixlore.dev>
References: <33700@nixpkgs.nixlore.dev> <33700.rc164538542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33700#discussion_r164659581
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/misc/nixpkgs.nix b/nixos/modules/misc/nixpkgs.nix
> @@ -42,12 +44,47 @@ let
> [...]
> +        where `nixpkgs` is the copy of Nixpkgs that corresponds
> +        to this NixOS distribution; it is part of the same directory tree.
> +        The arguments are taken from the configuration options
> +        `config.nixpkgs.config`,
> +        `config.nixpkgs.overlays`, etc.
> +        ''
> +        ;
> +      default = import ../../.. { inherit (cfg) config overlays system; };

Maybe add the rest as part of the documentation attribute, and/or use `<nixos>` instead of `../../..` even if this is not exactly true.
