From: "shlevy" <shlevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] haskell infra: Fix cross compilation to work with new system
Date: Sat, 24 Jun 2017 00:43:37 +0000
Message-ID: <26799.rc123865900@nixpkgs.nixlore.dev>
In-Reply-To: <26799.r46114733@nixpkgs.nixlore.dev>
References: <26799@nixpkgs.nixlore.dev> <26799.r46114733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26799#discussion_r123865900
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/ghc/8.2.1.nix b/pkgs/development/compilers/ghc/8.2.1.nix
> @@ -1,29 +1,58 @@
> [...]
> +
> +, # LLVM is conceptually a run-time-only depedendency, but for
> +  # non-x86, we need LLVM to bootstrap later stages, so it becomes a
> +  # build-time dependency too.
> +  #
> +  # We generally want the latest llvm package set, which would normally be
> +  # `llvmPackages` on most platforms. But on Darwin, the default is the version
> +  # released with OSX, so we force 3.9, which is the correct version at this

nixpkgs convention is to override versions like this at the callPackage site, not here.
