From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] GHC 8.4: compiler and package fixes
Date: Fri, 19 Jan 2018 11:56:48 +0000
Message-ID: <34023.rc162603775@nixpkgs.nixlore.dev>
In-Reply-To: <34023.patch.8d027c1113ef@nixpkgs.nixlore.dev>
References: <34023@nixpkgs.nixlore.dev> <34023.patch.8d027c1113ef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34023#discussion_r162603775
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-ghc-8.4.x.nix b/pkgs/development/haskell-modules/configuration-ghc-8.4.x.nix
> @@ -0,0 +1,764 @@
> [...]
> +    sha256          = "0swgkzkfrwj0ac7lssn8rnrdfmh3lcsdn5fbq2iwv55di6jbc0pp";
> +
> +  });
> +
> +
> +# Upstreamed
> +
> +  constraints = overrideCabal super.constraints (drv: {

I really don't like these overrides because they unconditionally override whatever version `hackage-packages.nix` provides -- even if the version in there is actually newer than the one we hard-code here. I'd very much prefer to have these overrides import the relevant *patches*, because then we'd at least notice when they cease to apply to the upstream version.
