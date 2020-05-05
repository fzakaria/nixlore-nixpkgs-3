From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] Agda rework
Date: Tue, 05 May 2020 20:21:16 +0000
Message-ID: <76653.rc420381986@nixpkgs.nixlore.dev>
In-Reply-To: <76653.patch.d30e2468e0c7@nixpkgs.nixlore.dev>
References: <76653@nixpkgs.nixlore.dev> <76653.patch.d30e2468e0c7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76653#discussion_r420381986
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/agda.section.md b/doc/languages-frameworks/agda.section.md
> @@ -0,0 +1,85 @@
> [...]
> +## Compiling Agda
> +Agda modules can be compiled with the `--compile` flag. A version of `ghc` with `ieee` is made available to the Agda program via the `--with-compiler` flag.
> +This can be overridden by a different version of `ghc` as follows:
> +
> +```
> +agda.withPackages {
> +  pkgs = [ ... ];
> +  ghc = myGhcDerivation;

Could put some realistic example like
```suggestion
  ghc = haskell.compiler.ghcHEAD;
```
