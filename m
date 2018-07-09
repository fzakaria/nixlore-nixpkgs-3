From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Haskell bash completion
Date: Mon, 09 Jul 2018 10:43:22 +0000
Message-ID: <42657.rc200957953@nixpkgs.nixlore.dev>
In-Reply-To: <42657.patch.7b048d16bb64@nixpkgs.nixlore.dev>
References: <42657@nixpkgs.nixlore.dev> <42657.patch.7b048d16bb64@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42657#discussion_r200957953
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/lib.nix b/pkgs/development/haskell-modules/lib.nix
> @@ -193,6 +193,42 @@ rec {
> [...]
> +   * share/bash-completion/completions/${command} file.
> +   *
> +   *   appendCompletion command pkg
> +   *
> +   *     command: name of an executable
> +   *         pkg: Haskell package that build the executable
> +   */
> +  appendCompletion = command: pkg:

I believe that `generateCompletion` is a more descriptive name than `appendCompletion`. Also, there might be more than one way to generate those files depending on which option parsing library is used, therefore it might be a good idea to put the `optparse-applicative` in there somehow, i.e. `generateOptparseApplicativeCompletion`.
