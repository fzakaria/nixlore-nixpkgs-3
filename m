From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hpack-convert: 1.0.1 -> 1.0.2
Date: Mon, 13 May 2019 20:22:18 +0000
Message-ID: <59438.rc283519709@nixpkgs.nixlore.dev>
In-Reply-To: <59438.patch.33c78e41f94d@nixpkgs.nixlore.dev>
References: <59438@nixpkgs.nixlore.dev> <59438.patch.33c78e41f94d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59438#discussion_r283519709
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -1267,4 +1267,16 @@ self: super: {
>    # Haddock failure: https://github.com/haskell/haddock/issues/979
>    esqueleto = dontHaddock (dontCheck super.esqueleto);
>  
> +  # Get hpack-convert to compile with the versions of its dependencies in nixpkgs.
> +  # The tests are still broken
> +  hpack-convert = dontCheck (overrideSrc super.hpack-convert {
> +    version = "1.0.2";

As far as I can see, 1.0.2 is not released? https://github.com/yamadapc/hpack-convert/releases
