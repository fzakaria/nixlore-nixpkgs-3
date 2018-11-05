From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] NixOS: use overlays when nixpkgs.pkgs is set
Date: Mon, 05 Nov 2018 08:04:34 +0000
Message-ID: <49256.rc230658500@nixpkgs.nixlore.dev>
In-Reply-To: <49256.rc230615634@nixpkgs.nixlore.dev>
References: <49256@nixpkgs.nixlore.dev> <49256.rc230615634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49256#discussion_r230658500
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/stage.nix b/pkgs/top-level/stage.nix
> @@ -164,7 +164,9 @@ let
>      # preexisting overlays. Prefer to initialize with the right overlays
>      # in one go when calling Nixpkgs, for performance and simplicity.
>      appendOverlays = extraOverlays:
> -      import ./stage.nix (args // { overlays = args.overlays ++ extraOverlays; });
> +      if extraOverlays == []
> +      then self
> +      else import ./stage.nix (args // { overlays = args.overlays ++ extraOverlays; });

Everything passed to `stage.nix` is in `args`, which is repeated here.

More precisely, `config` is already in `args`. `crossSystem` and `localSystem` are already part of `args.stdenv`.
