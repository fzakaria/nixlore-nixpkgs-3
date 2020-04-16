From: "laMudri" <laMudri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] Agda rework
Date: Thu, 16 Apr 2020 14:29:58 +0000
Message-ID: <76653.rc409602988@nixpkgs.nixlore.dev>
In-Reply-To: <76653.rc409528668@nixpkgs.nixlore.dev>
References: <76653@nixpkgs.nixlore.dev> <76653.rc409528668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76653#discussion_r409602988
X-GitHub-Login: laMudri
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

I'm guessing it's required in order to pre-build the library. If it doesn't exist, you'd probably have to patch the source repository (which shouldn't be too hard).
