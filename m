From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] enable split-output builds for all haskellPackages
Date: Thu, 20 Jul 2017 07:53:32 +0000
Message-ID: <27196.rc128446780@nixpkgs.nixlore.dev>
In-Reply-To: <27196.patch.a39cad9e8ef0@nixpkgs.nixlore.dev>
References: <27196@nixpkgs.nixlore.dev> <27196.patch.a39cad9e8ef0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27196#discussion_r128446780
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
> +, hasDocDir ? true

What exactly makes a Haskell build have a doc dir? Am I correct in assuming that this equivalent to `doHaddock || extra-doc-files /= []`?
