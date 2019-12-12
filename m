From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Unbreak ghcide and bump haskell-lsp version
Date: Thu, 12 Dec 2019 23:58:08 +0000
Message-ID: <75449.rc357429678@nixpkgs.nixlore.dev>
In-Reply-To: <75449.rc356361205@nixpkgs.nixlore.dev>
References: <75449@nixpkgs.nixlore.dev> <75449.rc356361205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75449#discussion_r357429678
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix.yaml
> @@ -865,8 +865,8 @@ default-package-overrides:
>    - haskell-gi-base ==0.23.0
>    - haskell-gi-overloading ==1.0
>    - haskell-lexer ==1.0.2
> -  - haskell-lsp ==0.15.0.0
> -  - haskell-lsp-types ==0.15.0.0
> +  - haskell-lsp ==0.17.0.0
> +  - haskell-lsp-types ==0.17.0.0

@turion

> I don't really understand how this change gets here.

I think there is an automatic script that updates the `haskell-updates` branch with recent package versions from Hackage.  (Or maybe it is semi-automatic and peti has to run it by hand)

You can see the current state of `haskell-updates` here (including a bunch of commits with the message `hackage-packages.nix: automatic Haskell package set update`):

https://github.com/NixOS/nixpkgs/pull/75429

At some point (maybe today or tomorrow?) one of these Haskell package set updates should contain the new version of `ghcide`.  At that point you should be able to rebase this PR on `haskell-updates` and use the new version of `haskell-lsp`.
