From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Haskell bash completion
Date: Mon, 09 Jul 2018 10:44:36 +0000
Message-ID: <42657.rc200958207@nixpkgs.nixlore.dev>
In-Reply-To: <42657.patch.7b048d16bb64@nixpkgs.nixlore.dev>
References: <42657@nixpkgs.nixlore.dev> <42657.patch.7b048d16bb64@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42657#discussion_r200958207
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/lib.nix b/pkgs/development/haskell-modules/lib.nix
> @@ -193,6 +193,42 @@ rec {
> [...]
> +   *
> +   *     command: name of an executable
> +   *         pkg: Haskell package that build the executable
> +   */
> +  appendCompletion = command: pkg:
> +    overrideCabal pkg (old: {
> +      postInstall = old.postInstall or "" + ''
> +        echo "installing bash completion script for ${command}"

I suppose we'd also want completion files for `zsh` and `fish`? `optparse-applicative` can generate those as well.
