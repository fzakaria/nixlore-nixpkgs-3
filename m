From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] GHC 8.4: compiler and package fixes
Date: Fri, 19 Jan 2018 11:55:12 +0000
Message-ID: <34023.rc162603477@nixpkgs.nixlore.dev>
In-Reply-To: <34023.patch.8d027c1113ef@nixpkgs.nixlore.dev>
References: <34023@nixpkgs.nixlore.dev> <34023.patch.8d027c1113ef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34023#discussion_r162603477
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-ghc-8.4.x.nix b/pkgs/development/haskell-modules/configuration-ghc-8.4.x.nix
> @@ -0,0 +1,764 @@
> [...]
> +  # A bunch of jailbreaks due to 'base' bump
> +  old-time = doJailbreak super.old-time;
> +  old-locale = doJailbreak super.old-locale;
> +  atomic-primops = doJailbreak (appendPatch super.atomic-primops ./patches/atomic-primops-Cabal-1.25.patch);
> +  hashable = doJailbreak super.hashable;
> +
> +  # Great Fire of China
> +  blaze-markup = overrideCabal super.blaze-markup (drv: {

Why don't you use `self.blaze-markup_0_8_2_0`?
