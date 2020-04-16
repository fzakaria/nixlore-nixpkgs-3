From: "alexarice" <alexarice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] Agda rework
Date: Thu, 16 Apr 2020 15:40:42 +0000
Message-ID: <76653.rc409657144@nixpkgs.nixlore.dev>
In-Reply-To: <76653.rc409528668@nixpkgs.nixlore.dev>
References: <76653@nixpkgs.nixlore.dev> <76653.rc409528668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76653#discussion_r409657144
X-GitHub-Login: alexarice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/agda.section.md b/doc/languages-frameworks/agda.section.md
> @@ -0,0 +1,79 @@
> [...]
> +```
> +
> +## Writing Agda packages
> +To write a nix derivation for an agda library, first check that the library has a `*.agda-lib` file.
> +
> +A derivation can then be written using `agda.mkDerivation`. This has similar arguments to `stdenv.mkDerivation` with the following exceptions:
> ++ The `buildInputsAgda` should be used for agda library dependencies.
> ++ `everythingFile` can be used to specify the location of the `Everything.agda` file, defaulting to `./Everything.agda`.

You can also override the buildPhase, for example if the library uses a makefile
