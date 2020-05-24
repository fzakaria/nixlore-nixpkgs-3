From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/xsession: check for env vars
Date: Sun, 24 May 2020 09:11:16 +0000
Message-ID: <42677.rc429615570@nixpkgs.nixlore.dev>
In-Reply-To: <42677.patch.36f316e6bdd2@nixpkgs.nixlore.dev>
References: <42677@nixpkgs.nixlore.dev> <42677.patch.36f316e6bdd2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42677#discussion_r429615570
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/display-managers/default.nix b/nixos/modules/services/x11/display-managers/default.nix
> @@ -110,22 +115,19 @@ let
>  
>        # Speed up application start by 50-150ms according to
>        # http://kdemonkey.blogspot.nl/2008/04/magic-trick.html
> -      rm -rf "$HOME/.compose-cache"
> -      mkdir "$HOME/.compose-cache"
> +      compose_cache="''${$XCOMPOSECACHE:-$HOME/.compose-cache}"
> +      rm -rf "$compose_cache"
> +      mkdir -p "$compose_cache"

Maybe explicitly unset `compose_cache` when we're done with it?
