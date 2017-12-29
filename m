From: "shlevy" <shlevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "Revert "hslib: Function to extract the haskell build inputs of a package.""
Date: Fri, 29 Dec 2017 19:38:36 +0000
Message-ID: <33158.rc159097116@nixpkgs.nixlore.dev>
In-Reply-To: <33158.rc159094832@nixpkgs.nixlore.dev>
References: <33158@nixpkgs.nixlore.dev> <33158.rc159094832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33158#discussion_r159097116
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/lib.nix b/pkgs/development/haskell-modules/lib.nix
> @@ -147,4 +147,84 @@ rec {
> [...]
> +  # This is useful to build environments for developing on that
> +  # package.
> +  getHaskellBuildInputs = p:
> +    (p.override { mkDerivation = extractBuildInputs p.ghc;
> +                }).haskellBuildInputs;
> +
> +  ghcInfo = ghc:
> +    rec { isCross = (ghc.cross or null) != null;

I'm not sure, this is just the logic currently in generic-builder.nix. @Ericson2314 would know better.
