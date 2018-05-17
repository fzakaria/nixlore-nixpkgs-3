From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] ghc, haskell-infra: Improve cross-compilation
Date: Thu, 17 May 2018 23:49:48 +0000
Message-ID: <40642.rc189132321@nixpkgs.nixlore.dev>
In-Reply-To: <40642.rc189130935@nixpkgs.nixlore.dev>
References: <40642@nixpkgs.nixlore.dev> <40642.rc189130935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40642#discussion_r189132321
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/ghc/8.4.2.nix b/pkgs/development/compilers/ghc/8.4.2.nix
> @@ -24,7 +24,15 @@
> [...]
> +, # Whetherto build terminfo.
> +  enableTerminfo ? !targetPlatform.isWindows
> +
>  , version ? "8.4.2"
> +
> +  # What flavour to build. An empty string indicates no
> +  # specific flavour and falls back to ghc default values.
> +, ghcFlavour ? ""

Can we also backport this change to the earlier GHCs for consistency?
