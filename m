From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Fix some GHC dependencies on iOS
Date: Wed, 16 May 2018 16:17:30 +0000
Message-ID: <40393.rc188686796@nixpkgs.nixlore.dev>
In-Reply-To: <40393.r120715879@nixpkgs.nixlore.dev>
References: <40393@nixpkgs.nixlore.dev> <40393.r120715879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40393#discussion_r188686796
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/generic-builder.nix b/pkgs/development/haskell-modules/generic-builder.nix
> @@ -170,11 +174,11 @@ let
> [...]
> -  propagatedBuildInputs = buildDepends ++ libraryHaskellDepends ++ executableHaskellDepends;
> -  otherBuildInputs = setupHaskellDepends ++ extraLibraries ++ librarySystemDepends ++ executableSystemDepends ++
> -                     optionals (allPkgconfigDepends != []) allPkgconfigDepends ++
> -                     optionals doCheck (testDepends ++ testHaskellDepends ++ testSystemDepends ++ testToolDepends) ++
> -                     optionals doBenchmark (benchmarkDepends ++ benchmarkHaskellDepends ++ benchmarkSystemDepends ++ benchmarkToolDepends);
> +  propagatedBuildInputs = buildDepends ++ libraryHaskellDepends ++ executableHaskellDepends ++ libraryFrameworkDepends;
> +  otherBuildInputs = setupHaskellDepends ++ extraLibraries ++ librarySystemDepends ++ executableSystemDepends ++ executableFrameworkDepends ++
> +                     optionals (allPkgconfigDepends != []) ([pkgconfig] ++ allPkgconfigDepends) ++

Why do you add `[pkgconfig]` here? It's already part of `nativeBuildInputs`.
