From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages: apply GHC specific overrides before GHCJS
Date: Wed, 08 Mar 2017 08:43:57 +0000
Message-ID: <23610.rc104868556@nixpkgs.nixlore.dev>
In-Reply-To: <23610.patch.b9c7d291bc38@nixpkgs.nixlore.dev>
References: <23610@nixpkgs.nixlore.dev> <23610.patch.b9c7d291bc38@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23610#discussion_r104868556
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/haskell-packages.nix b/pkgs/top-level/haskell-packages.nix
> @@ -15,6 +15,8 @@ let # These are attributes in compiler and packages that don't support integer-s
>        "uhc"
>        "integer-simple"
>      ];
> +    extendCompose = a: b: self: super: let super' = b self super; in super' // a self (super // super');

This function belongs into `lib/trivial.nix`.
