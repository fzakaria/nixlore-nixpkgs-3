From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: Add nixpkgs.pkgs option
Date: Mon, 29 Jan 2018 20:14:23 +0000
Message-ID: <33700.rc164550991@nixpkgs.nixlore.dev>
In-Reply-To: <33700.rc164538542@nixpkgs.nixlore.dev>
References: <33700@nixpkgs.nixlore.dev> <33700.rc164538542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33700#discussion_r164550991
X-GitHub-Login: roberth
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

That didn't look so good. Can't just move documentation around.

Now I've removed the docbook tags and added `literalExample` to remove the quotes. It's a code literal now, which is almost good. I can't put code like `import ../../../ { whatever}` without an explanation there. That'd be too vague.
So not perfect, but at least the formatting is a lot less wrong now.
