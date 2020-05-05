From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] Agda rework
Date: Tue, 05 May 2020 21:29:47 +0000
Message-ID: <76653.rc420418070@nixpkgs.nixlore.dev>
In-Reply-To: <76653.rc420383967@nixpkgs.nixlore.dev>
References: <76653@nixpkgs.nixlore.dev> <76653.rc420383967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76653#discussion_r420418070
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

Let's consider typical options for `buildInputs`. You could do it during evaluation by evaluating a predicate like `(p: p ? everythingFile)`, or you could add a `setupHook` in `Agda.mkDerivation` in which Agda derivations will populate some shell variable (":" separated string or a bash array). Latter option should allow a single derivation to potentially provide several libraries.
