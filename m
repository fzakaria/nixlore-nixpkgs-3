From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Fix some GHC dependencies on iOS
Date: Sat, 12 May 2018 08:14:45 +0000
Message-ID: <40393.rc187767746@nixpkgs.nixlore.dev>
In-Reply-To: <40393.r119620548@nixpkgs.nixlore.dev>
References: <40393@nixpkgs.nixlore.dev> <40393.r119620548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40393#discussion_r187767746
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/generic-builder.nix b/pkgs/development/haskell-modules/generic-builder.nix
> @@ -170,9 +174,9 @@ let
> [...]
>                        buildTools ++ libraryToolDepends ++ executableToolDepends;
> -  propagatedBuildInputs = buildDepends ++ libraryHaskellDepends ++ executableHaskellDepends;
> -  otherBuildInputs = setupHaskellDepends ++ extraLibraries ++ librarySystemDepends ++ executableSystemDepends ++
> -                     optionals (allPkgconfigDepends != []) allPkgconfigDepends ++
> +  propagatedBuildInputs = buildDepends ++ libraryHaskellDepends ++ executableHaskellDepends ++ libraryDarwinFrameworkDepends;
> +  otherBuildInputs = setupHaskellDepends ++ extraLibraries ++ librarySystemDepends ++ executableSystemDepends ++ executableDarwinFrameworkDepends ++
> +                     optionals (allPkgconfigDepends != []) ([pkgconfig] ++ allPkgconfigDepends) ++
>                       optionals doCheck (testDepends ++ testHaskellDepends ++ testSystemDepends ++ testToolDepends) ++

We require a `testFrameworkDepends` argument, too.
