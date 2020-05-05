From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] Agda rework
Date: Tue, 05 May 2020 22:32:53 +0000
Message-ID: <76653.rc420445979@nixpkgs.nixlore.dev>
In-Reply-To: <76653.rc420383967@nixpkgs.nixlore.dev>
References: <76653@nixpkgs.nixlore.dev> <76653.rc420383967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76653#discussion_r420445979
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/agda.section.md b/doc/languages-frameworks/agda.section.md
> @@ -0,0 +1,85 @@
> [...]
> +}
> +```
> +
> +## Writing Agda packages
> +To write a nix derivation for an agda library, first check that the library has a `*.agda-lib` file.
> +
> +A derivation can then be written using `agda.mkDerivation`. This has similar arguments to `stdenv.mkDerivation` with the following exceptions:
> ++ The `buildInputsAgda` should be used for agda library dependencies.

You also get `propagatedBuildInputs` working for free as well as some cross stuff (may not be so relevant for Agda).
