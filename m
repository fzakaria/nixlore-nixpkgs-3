From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] shellFor: Refactor for consistency and cross
Date: Tue, 24 Dec 2019 05:38:03 +0000
Message-ID: <76349.rc361070173@nixpkgs.nixlore.dev>
In-Reply-To: <76349.patch.7d67db391991@nixpkgs.nixlore.dev>
References: <76349@nixpkgs.nixlore.dev> <76349.patch.7d67db391991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76349#discussion_r361070173
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/generic-builder.nix b/pkgs/development/haskell-modules/generic-builder.nix
> @@ -477,13 +516,47 @@ stdenv.mkDerivation ({
> [...]
>      haddockDir = self: if doHaddock then "${docdir self.doc}/html" else null;
>  
> -    env = shellFor {
> -      packages = p: [ drv ];
> -      inherit shellHook;
> -    };
> -
> +    envFunc = { withHoogle ? false, ... } @ args:

Could you add a comment about what this function does (and what types of arguments it is expecting and what it returns)?
