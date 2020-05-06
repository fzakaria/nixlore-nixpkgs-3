From: "turion" <turion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] Agda rework
Date: Wed, 06 May 2020 07:55:39 +0000
Message-ID: <76653.rc420607331@nixpkgs.nixlore.dev>
In-Reply-To: <76653.patch.d30e2468e0c7@nixpkgs.nixlore.dev>
References: <76653@nixpkgs.nixlore.dev> <76653.patch.d30e2468e0c7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76653#discussion_r420607331
X-GitHub-Login: turion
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

@veprbl This is the place I mean. I understood it like this: The "libraries" file is just a text file swimming in the store, and it gets `homeLibraries` as its last line. It's a bit like `extraConfig`. So I don't see a problem with having the path of an impure file as text there.
