From: "deepfire" <deepfire@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghc841 | hpack: SMP fix unmerged
Date: Mon, 26 Feb 2018 21:39:56 +0000
Message-ID: <35661.rc170744663@nixpkgs.nixlore.dev>
In-Reply-To: <35661.rc170702845@nixpkgs.nixlore.dev>
References: <35661@nixpkgs.nixlore.dev> <35661.rc170702845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35661#discussion_r170744663
X-GitHub-Login: deepfire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-ghc-8.4.x.nix b/pkgs/development/haskell-modules/configuration-ghc-8.4.x.nix
> @@ -385,6 +385,23 @@ self: super: {
>      };
>    });
>  
> +  ## Unmerged.  PR: https://github.com/sol/hpack/pull/277
> +  ## Issue: https://github.com/sol/hpack/issues/276
> +  hpack = overrideCabal super.hpack (drv: {

@peti, the unmerged PR is on top of `0.27`, so the instances simply do not exist -- the base for the PR is `340215bc936108edaa37fafa17ba71fc0550478a`, authored `Simon Hengel <sol@typeful.net>  2018-02-25 08:45:46`, so the very latest tip of upstream's `master`.
