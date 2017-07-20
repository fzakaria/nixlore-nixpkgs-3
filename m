From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] enable split-output builds for all haskellPackages
Date: Thu, 20 Jul 2017 07:50:10 +0000
Message-ID: <27196.rc128446243@nixpkgs.nixlore.dev>
In-Reply-To: <27196.patch.a39cad9e8ef0@nixpkgs.nixlore.dev>
References: <27196@nixpkgs.nixlore.dev> <27196.patch.a39cad9e8ef0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27196#discussion_r128446243
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/generic-builder.nix b/pkgs/development/haskell-modules/generic-builder.nix
> @@ -53,6 +53,8 @@
>  , coreSetup ? false # Use only core packages to build Setup.hs.
>  , useCpphs ? false
>  , hardeningDisable ? lib.optional (ghc.isHaLVM or false) "all"
> +, hasDataDir ? true

10933 out of 11949 Haskell packages have `hasDataDir = false` since they don't install any data files. Therefore, `false` should be the default -- not `true` -- so that we omit this attribute in 91% of all Haskell Nix expressions.

0d862e9f09a5fc4bf8414fa405df22f0d7c6984e adds that attribute to the package set for *all* expressions -- regardless of whether it's true or false -- so that we can switch the default in the generic builder easily.
