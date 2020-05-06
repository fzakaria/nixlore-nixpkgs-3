From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] Agda rework
Date: Wed, 06 May 2020 15:36:55 +0000
Message-ID: <76653.rc420889769@nixpkgs.nixlore.dev>
In-Reply-To: <76653.rc420607331@nixpkgs.nixlore.dev>
References: <76653@nixpkgs.nixlore.dev> <76653.rc420607331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76653#discussion_r420889769
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/agda/default.nix b/pkgs/build-support/agda/default.nix
> @@ -1,90 +1,72 @@
> [...]
> +    pkgs,
> +    homeLibraries ? "",
> +    ghc ? ghcWithPackages (p: with p; [ ieee ])
> +  }: let
> +    pkgs' = if builtins.isList pkgs then pkgs else pkgs self;
> +    library-file = writeText "libraries" ''
> +      ${(concatMapStringsSep "\n" (p: "${p}/${p.libraryFile}") pkgs')}
> +      ${homeLibraries}

I see what you want here. Perhaps, this should not be set with nix, but rather patch agda (and send patches upstream) or make a wrapper to read extra library paths from a command line argument or an environment variable instead of file in the store.
