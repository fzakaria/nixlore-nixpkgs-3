From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.superbuffer: fix build
Date: Mon, 25 Mar 2019 12:53:35 +0000
Message-ID: <58199.rc268625226@nixpkgs.nixlore.dev>
In-Reply-To: <58199.patch.32ec718b57ac@nixpkgs.nixlore.dev>
References: <58199@nixpkgs.nixlore.dev> <58199.patch.32ec718b57ac@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58199#discussion_r268625226
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -1217,6 +1217,14 @@ self: super: {
>      })];
>    });
> 
> +  # Remove unecessary constraint:
> +  # https://github.com/agrafix/superbuffer/pull/2
> +  superbuffer = overrideCabal super.superbuffer (drv: {
> +    postPatch = ''
> +      sed -i 's#QuickCheck < 2.10#QuickCheck < 2.13#' superbuffer.cabal

If you wanted to go all out you could `fetchpatch` that change from https://github.com/agrafix/superbuffer/pull/2.patch and apply it instead of using `sed`. It's not a big difference, but the advantage is that the patch will fail to apply once an update comes out that fixes the issue and then we'll notice that the patch can be removed.
