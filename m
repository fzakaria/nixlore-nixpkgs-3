From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/26] HaskellNet, HaskellNet-SSL: jailbreak to fix dependencies versions
Date: Fri, 29 Nov 2019 19:17:05 +0000
Message-ID: <73913.rc352229884@nixpkgs.nixlore.dev>
In-Reply-To: <73913.patch.3075f79b715e@nixpkgs.nixlore.dev>
References: <73913@nixpkgs.nixlore.dev> <73913.patch.3075f79b715e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73913#discussion_r352229884
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -142,26 +142,26 @@ self: super: {
> [...]
> -    then dontCheck (overrideCabal super.hakyll (drv: {
> -      testToolDepends = [];
> -    }))
> -    else super.hakyll;
> +           then dontCheck (overrideCabal super.hakyll (drv: {
> +             testToolDepends = [];
> +           }))
> +           else super.hakyll;

What is this change about? This looks like you're changing only whitespace.
