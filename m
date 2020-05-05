From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] Agda rework
Date: Tue, 05 May 2020 22:30:36 +0000
Message-ID: <76653.rc420445032@nixpkgs.nixlore.dev>
In-Reply-To: <76653.rc420383967@nixpkgs.nixlore.dev>
References: <76653@nixpkgs.nixlore.dev> <76653.rc420383967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76653#discussion_r420445032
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

Well, if agda doesn't accept environment options, then your wrapper could, or the builder for the wrapper could.

I believe there, more popular option to only have the hook in the main Agda derivation. I believe `addEnvHooks` (https://nixos.org/nixpkgs/manual/#ssec-setup-hooks) should run it over `buildInputs` for you:
* https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/interpreters/python/setup-hook.sh
* https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/interpreters/perl/setup-hook.sh
* https://github.com/NixOS/nixpkgs/blob/master/pkgs/tools/typesetting/tex/texlive/setup-hook.sh - example with a check (for the path you can always use "$out/nix-support/agda" if you are out of ideas)
