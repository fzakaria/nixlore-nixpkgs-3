From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] More GHC8.8.1 fixes
Date: Mon, 16 Sep 2019 19:50:29 +0000
Message-ID: <68935.rc324855119@nixpkgs.nixlore.dev>
In-Reply-To: <68935.patch.7c01e3209c08@nixpkgs.nixlore.dev>
References: <68935@nixpkgs.nixlore.dev> <68935.patch.7c01e3209c08@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68935#discussion_r324855119
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -1005,7 +1005,7 @@ self: super: {
>    spdx = dontCheck super.spdx;
>  
>    # The test suite does not know how to find the 'alex' binary.
> -  alex = overrideCabal super.alex (drv: {
> +  alex = overrideCabal (appendPatch super.alex ./patches/alex-3.2.4-ghc8.8.x.patch) (drv: {

Maybe this patch could just be applied in the `configuration-ghc-8.8.x.nix` file?  That would make it a little easier to remember to remove when an new release of `alex` is made.

Also, in general, people don't like carrying around patches in this `nixpkgs` repo if it is at all possible to just fetch them from upstream.  You can find a bunch of examples of how to do this in `configuration-ghc-8.8.x.nix` (all the places using `fetchpatch`).
