From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xmonad service: add .config option
Date: Thu, 29 Nov 2018 16:06:46 +0000
Message-ID: <51206.rc237550387@nixpkgs.nixlore.dev>
In-Reply-To: <51206.patch.3eefc0b90923@nixpkgs.nixlore.dev>
References: <51206@nixpkgs.nixlore.dev> <51206.patch.3eefc0b90923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51206#discussion_r237550387
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/window-managers/xmonad.nix b/nixos/modules/services/x11/window-managers/xmonad.nix
> @@ -48,13 +56,36 @@ in
> [...]
> +
> +      config = mkOption {
> +        default = null;
> +        type = lib.types.nullOr lib.types.string;
> +        description = ''
> +          Configuration from which XMonad gets compiled. If no value
> +          is specified, the xmonad config from $HOME/.xmonad is taken.
> +          If you use xmonad --recompile $HOME/.xmonad will be taken as

Add comma after --recompile? (I find it easier to read that way.)
