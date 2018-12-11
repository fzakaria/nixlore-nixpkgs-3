From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xmonad service: add .config option
Date: Tue, 11 Dec 2018 21:44:29 +0000
Message-ID: <51206.rc240802515@nixpkgs.nixlore.dev>
In-Reply-To: <51206.patch.3eefc0b90923@nixpkgs.nixlore.dev>
References: <51206@nixpkgs.nixlore.dev> <51206.patch.3eefc0b90923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51206#discussion_r240802515
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/window-managers/xmonad.nix b/nixos/modules/services/x11/window-managers/xmonad.nix
> @@ -48,13 +56,36 @@ in
> [...]
> +          If you use xmonad --recompile, $HOME/.xmonad will be taken as
> +          the configuration, but on the next restart of display-manager
> +          this config will be reapplied.
> +        '';
> +        example = ''
> +          import XMonad
> +
> +          main = xmonad defaultConfig

I think it would be better to recommend `launch` over `xmonad`. Since we're generating the configuration with Nix, we should leave out the compiling a haskell file in the home directory and reloading that `xmonad` does.
