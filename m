From: "nbp" <nbp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pkgs.extend for adding overlays
Date: Mon, 15 Oct 2018 17:45:30 +0000
Message-ID: <47430.rc225257027@nixpkgs.nixlore.dev>
In-Reply-To: <47430.rc225107762@nixpkgs.nixlore.dev>
References: <47430@nixpkgs.nixlore.dev> <47430.rc225107762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47430#discussion_r225257027
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/stage.nix b/pkgs/top-level/stage.nix
> @@ -154,6 +154,19 @@ let
> [...]
>        };
>      };
> +
> +    # Extend the package set with zero or more overlays. This preserves
> +    # preexisting overlays. Prefer to initialize with the right overlays
> +    # in one go when calling Nixpkgs, for performance and simplicity.
> +    appendOverlays = extraOverlays:
> +      import ./stage.nix (args // { overlays = args.overlays ++ extraOverlays; });

Oh, I see what you mean. I thought of it only as an implementation short-cut and not as a function to be used directly. I guess you are right and this should remain exposed.
