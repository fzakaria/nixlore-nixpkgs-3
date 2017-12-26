From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hslib: Function to extract the haskell build inputs of a package.
Date: Tue, 26 Dec 2017 06:17:14 +0000
Message-ID: <33012.rc158671240@nixpkgs.nixlore.dev>
In-Reply-To: <33012.rc158595210@nixpkgs.nixlore.dev>
References: <33012@nixpkgs.nixlore.dev> <33012.rc158595210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33012#discussion_r158671240
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/generic-builder.nix b/pkgs/development/haskell-modules/generic-builder.nix
> @@ -146,25 +139,11 @@ let
> [...]
> -  isSystemPkg = x: !isHaskellPkg x;
> -
> -  allPkgconfigDepends = pkgconfigDepends ++ libraryPkgconfigDepends ++ executablePkgconfigDepends ++
> -                        optionals doCheck testPkgconfigDepends ++ optionals doBenchmark benchmarkPkgconfigDepends;
> +  inherit (haskellLib.extractBuildInputs ghc (args // { inherit doCheck doBenchmark; }))
> +    allPkgconfigDepends propagatedBuildInputs otherBuildInputs haskellBuildInputs systemBuildInputs;
>  
>    nativeBuildInputs = optional (allPkgconfigDepends != []) pkgconfig ++

@shlevy What do you mean nothing has changed?

As to them not being in `pkg.env`, that's an error I have some disorganized commits I intend to add to #26799 after #26805 finally lands. I started making a `buildInputs` vs `nativeBuildInputs` distinction in #26480 and should have fixed `pkg.env` then.
