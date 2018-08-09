From: "basvandijk" <basvandijk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yi: fix build
Date: Thu, 09 Aug 2018 19:16:07 +0000
Message-ID: <44830.rc209048026@nixpkgs.nixlore.dev>
In-Reply-To: <44830.patch.7f12361e62b6@nixpkgs.nixlore.dev>
References: <44830@nixpkgs.nixlore.dev> <44830.patch.7f12361e62b6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44830#discussion_r209048026
X-GitHub-Login: basvandijk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -1114,10 +1114,13 @@ self: super: {
> [...]
>    sexpr =
>      appendPatch (overrideCabal super.sexpr (drv: {
>        isExecutable = false;
>        libraryHaskellDepends = drv.libraryHaskellDepends ++ [self.QuickCheck];
>      })) ./patches/sexpr-0.2.1.patch;
> +
> +  #
> +  yi-core = super.yi-core.override { yi-language = self.yi-language_0_18_0; };

The reason `yi-language` is at version `0.17.1` is because `configuration-hackage2nix.yaml` [specifies that](https://github.com/NixOS/nixpkgs/blob/e78bc3e38848d9a2b132612291869e4ed35fd626/pkgs/development/haskell-modules/configuration-hackage2nix.yaml#L2349). The reason it specifies that is because [`yi-core-0.17.1` is in the latest LTS](https://www.stackage.org/lts-12.5/package/yi-language). Since `yi-core` is apparantely [not in the LTS](https://www.stackage.org/lts-12.5/hoogle?q=yi-core) it defaults to the latest version which is 0.18.0. So your override is the right thing to do.

You could add a comment to instruct to remove the override once `yi-language >= 0.18` is in the LTS.
