From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.ghcWithPackages: Wrap haddock with GHC lib dir
Date: Thu, 15 Mar 2018 18:36:54 +0000
Message-ID: <37132.rc174889164@nixpkgs.nixlore.dev>
In-Reply-To: <37132.patch.2956cc87603b@nixpkgs.nixlore.dev>
References: <37132@nixpkgs.nixlore.dev> <37132.patch.2956cc87603b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37132#discussion_r174889164
X-GitHub-Login: peti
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

Oh, could you please add a reference to https://github.com/NixOS/nixpkgs/issues/36976 into the source code as a comment? That makes it easier for people who are reading the source code to grok why that wrapper is necessary.
