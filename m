From: "angerman" <angerman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] ghc, haskell-infra: Improve cross-compilation
Date: Fri, 18 May 2018 06:15:25 +0000
Message-ID: <40642.rc189171695@nixpkgs.nixlore.dev>
In-Reply-To: <40642.rc189130935@nixpkgs.nixlore.dev>
References: <40642@nixpkgs.nixlore.dev> <40642.rc189130935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40642#discussion_r189171695
X-GitHub-Login: angerman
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

We can. But I'd argue against it. I'd rather see us align the 8.{4,6}.y and head into a `common` form, and then graft previous version onto the `common.nix`. Otherwise we are going to end up backporting this stuff every time again across all expressions.
