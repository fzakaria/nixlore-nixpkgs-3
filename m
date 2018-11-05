From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] NixOS: use overlays when nixpkgs.pkgs is set
Date: Mon, 05 Nov 2018 08:00:03 +0000
Message-ID: <49256.rc230657694@nixpkgs.nixlore.dev>
In-Reply-To: <49256.rc230615618@nixpkgs.nixlore.dev>
References: <49256@nixpkgs.nixlore.dev> <49256.rc230615618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49256#discussion_r230657694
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

All memoization I know of in Nix is either
 - import caching
 - reusing thunks

Neither of these covers the function application.

Then there's Eelco's [memoise branch](https://github.com/NixOS/nix/commit/0395b9b94af56bb814810a32d680c606614b29e0) which he hasn't merged.
Implicit memoization everywhere doesn't seem feasible.
