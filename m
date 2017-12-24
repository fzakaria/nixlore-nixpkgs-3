From: "shlevy" <shlevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hslib: Function to extract the haskell build inputs of a package.
Date: Sun, 24 Dec 2017 15:04:21 +0000
Message-ID: <33012.rc158603986@nixpkgs.nixlore.dev>
In-Reply-To: <33012.rc158595210@nixpkgs.nixlore.dev>
References: <33012@nixpkgs.nixlore.dev> <33012.rc158595210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33012#discussion_r158603986
X-GitHub-Login: shlevy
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

Nothing has changed with these, they're not available in pkg.env either...
