From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] darcs: compile with ghc 8.8
Date: Sat, 18 Apr 2020 01:51:21 +0000
Message-ID: <84573.rc410548241@nixpkgs.nixlore.dev>
In-Reply-To: <84573.patch.03891261d49d@nixpkgs.nixlore.dev>
References: <84573@nixpkgs.nixlore.dev> <84573.patch.03891261d49d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84573#discussion_r410548241
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -45,6 +45,13 @@ self: super: {
> [...]
>    attoparsec-varword = dontCheck super.attoparsec-varword;
>  
> +  # http://bugs.darcs.net/issue2642
> +  darcs = doJailbreak (overrideCabal super.darcs (drv: {
> +    patches = [
> +      ./patches/darcs-2.14.2-Compile-against-GHC-8.8.patch
> +    ];
> +  }));

This should probably be using the `appendPatch` function.
