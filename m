From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] haskell-updates: get evaluating again
Date: Tue, 11 Feb 2020 03:00:05 +0000
Message-ID: <79789.rc377428264@nixpkgs.nixlore.dev>
In-Reply-To: <79789.patch.33c69f0fe86f@nixpkgs.nixlore.dev>
References: <79789@nixpkgs.nixlore.dev> <79789.patch.33c69f0fe86f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79789#discussion_r377428264
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -1254,7 +1254,13 @@ self: super: {
> [...]
> -  cabal-plan = super.cabal-plan.overrideScope (self: super: { optparse-applicative = self.optparse-applicative_0_15_1_0; ansi-terminal = self.ansi-terminal_0_10_2; base-compat = self.base-compat_0_11_1; semialign = self.semialign_1_1; time-compat = doJailbreak super.time-compat; });
> +  cabal-plan = super.cabal-plan.overrideScope (self: super: {
> +    optparse-applicative = self.optparse-applicative_0_15_1_0;
> +    ansi-terminal = self.ansi-terminal_0_10_3;
> +    base-compat = self.base-compat_0_11_1;
> +    semialign = self.semialign_1_1;
> +    time-compat = doJailbreak super.time-compat;
> +  });

I formatted this to be on multiple lines to make it a little easier to read.

The only change I made is to change `self.ansi-terminal_0_10_2` to `self.ansi-terminal_0_10_3`.
