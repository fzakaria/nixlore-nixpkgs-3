From: "turion" <turion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] Agda rework
Date: Tue, 21 Apr 2020 15:16:37 +0000
Message-ID: <76653.rc412276556@nixpkgs.nixlore.dev>
In-Reply-To: <76653.patch.d30e2468e0c7@nixpkgs.nixlore.dev>
References: <76653@nixpkgs.nixlore.dev> <76653.patch.d30e2468e0c7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76653#discussion_r412276556
X-GitHub-Login: turion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/agda.section.md b/doc/languages-frameworks/agda.section.md
> @@ -0,0 +1,81 @@
> [...]
> +## Writing Agda packages
> +To write a nix derivation for an agda library, first check that the library has a `*.agda-lib` file.
> +
> +A derivation can then be written using `agda.mkDerivation`. This has similar arguments to `stdenv.mkDerivation` with the following exceptions:
> ++ The `buildInputsAgda` should be used for agda library dependencies.
> ++ `everythingFile` can be used to specify the location of the `Everything.agda` file, defaulting to `./Everything.agda`. If this file does not exist then either it should be patched in or the buildPhase should be overriden (see below).
> ++ `libraryName` should be the name that appears in the `*.agda-lib` file, defaulting to `pname`.
> ++ `libraryFile` should be the file name of the `*.agda-lib` file, defaulting to `${libraryName}.agda-lib`.

Is it necessary to mention here that one shouldn't create this file in a way that adds it to the store as a single file?
