From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Get rid of most @rpath nonsense on Darwin
Date: Fri, 06 Oct 2017 18:35:46 +0000
Message-ID: <30150.rc143265831@nixpkgs.nixlore.dev>
In-Reply-To: <30150.patch.b426c85ce2f1@nixpkgs.nixlore.dev>
References: <30150@nixpkgs.nixlore.dev> <30150.patch.b426c85ce2f1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30150#discussion_r143265831
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/default.nix b/pkgs/stdenv/generic/default.nix
> @@ -81,7 +81,20 @@ let
> [...]
>  
> -      inherit preHook initialPath shell
> +      # We pretty much never need rpaths on Darwin, since all library path references
> +      # are absolute unless we go out of our way to make them relative (like with CF)
> +      # TODO: This really wants to be in stdenv/darwin but we don't have hostPlatform
> +      # there (yet?) so it goes here until then.
> +      preHook = preHook+ lib.optionalString buildPlatform.isDarwin ''
> +        export NIX_BUILD_DONT_SET_RPATH=1

I think the rpath flags for CoreFoundation are only added when this is not set. It probably should be moved outside of the conditional.
