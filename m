From: "srhb" <srhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.ghcWithPackages: Wrap haddock with GHC lib dir
Date: Thu, 15 Mar 2018 19:23:31 +0000
Message-ID: <37132.rc174903481@nixpkgs.nixlore.dev>
In-Reply-To: <37132.rc174889164@nixpkgs.nixlore.dev>
References: <37132@nixpkgs.nixlore.dev> <37132.rc174889164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37132#discussion_r174903481
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/with-packages-wrapper.nix b/pkgs/development/haskell-modules/with-packages-wrapper.nix
> @@ -95,6 +95,14 @@ symlinkJoin {
>          makeWrapper ${ghc}/bin/$prg $out/bin/$prg --add-flags "${packageDBFlag}=${packageCfgDir}"
>        fi
>      done
> +
> +    if [[ -x "${ghc}/bin/haddock" ]]; then

Oops, github got confused by my (too eager) squash. Here's the comment:

    # haddock was referring to the base ghc, https://github.com/NixOS/nixpkgs/issues/36976
