From: "nbp" <nbp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: Add nixpkgs.pkgs option
Date: Mon, 29 Jan 2018 19:30:22 +0000
Message-ID: <33700.rc164538542@nixpkgs.nixlore.dev>
In-Reply-To: <33700.patch.f2a45a47d4b4@nixpkgs.nixlore.dev>
References: <33700@nixpkgs.nixlore.dev> <33700.patch.f2a45a47d4b4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33700#discussion_r164538542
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

How does it render in the documentation? Isn't the `defaultText` supposed to provide a literal example of the `default` value?
