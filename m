From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] Agda rework
Date: Tue, 05 May 2020 20:48:21 +0000
Message-ID: <76653.rc420396526@nixpkgs.nixlore.dev>
In-Reply-To: <76653.patch.d30e2468e0c7@nixpkgs.nixlore.dev>
References: <76653@nixpkgs.nixlore.dev> <76653.patch.d30e2468e0c7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76653#discussion_r420396526
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/agda.section.md b/doc/languages-frameworks/agda.section.md
> @@ -0,0 +1,85 @@
> [...]
> ++ `libraryName` should be the name that appears in the `*.agda-lib` file, defaulting to `pname`.
> ++ `libraryFile` should be the file name of the `*.agda-lib` file, defaulting to `${libraryName}.agda-lib`.
> +
> +The build phase for `agda.mkDerivation` simply runs `agda` on the `Everything.agda` file. If something else is needed to build the package (e.g. `make`) then the `buildPhase` should be overridden (or a `preBuild` or `configurePhase` can be used if there are steps that need to be done prior to checking the `Everything.agda` file). A version of `agda` with the libraries `buildInputsAgda` is available during the build phase. The install phase simply copies all `.agda`, `.agdai` and `.agda-lib` files to the output directory. Again, this can be overridden.
> +
> +To add an agda package to `nixpkgs`, the derivation should be written to `pkgs/development/libraries/agda/${library-name}/` and an entry should be added to `pkgs/top-level/agda-packages.nix`. Here it is called in a scope with access to all other agda libraries, so the top line of the `default.nix` can look like:
> +```
> +{ mkDerivation, standard-library, fetchFromGitHub }:

Why not just insert a full example of a library? This would also illustrate what are semantics of `everythingFile`, `libraryName` and `libraryFile`.
