From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] fix `hoogleLocal` and `hoogle.nix` WIP
Date: Tue, 08 Aug 2017 00:17:48 +0000
Message-ID: <27991.rc131795301@nixpkgs.nixlore.dev>
In-Reply-To: <27991.rc131742719@nixpkgs.nixlore.dev>
References: <27991@nixpkgs.nixlore.dev> <27991.rc131742719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27991#discussion_r131795301
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -34,7 +34,7 @@ self: super: {
>    jailbreak-cabal = (disableSharedExecutables super.jailbreak-cabal).override { Cabal = self.Cabal_1_20_0_4; };
>  
>    # enable using a local hoogle with extra packagages in the database
> -  # nix-shell -p "haskellPackages.hoogleLocal (with haskellPackages; [ mtl lens ])"
> +  # nix-shell -p "haskellPackages.hoogleLocal { packages = with haskellPackages; [ mtl lens ]; }"

I couldn’t remember, fortunately my commit from Dec 2016 was pretty descriptive:

```
`packages` is not a function `HaskellPackages -> [Package]`, but rather an
arbitrary set of packages.
That is good, because that way it can be used e.g. to merge package databases
from other versions of the packageset.

It’s done as function with default argument, because otherwise the user has to
use `overrideCabal` to override `packages` in `hoogle.nix`.
```
