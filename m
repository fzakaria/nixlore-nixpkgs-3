From: "luc-tielen" <luc-tielen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] More GHC8.8.1 fixes
Date: Mon, 16 Sep 2019 20:09:41 +0000
Message-ID: <68935.rc324862850@nixpkgs.nixlore.dev>
In-Reply-To: <68935.rc324855119@nixpkgs.nixlore.dev>
References: <68935@nixpkgs.nixlore.dev> <68935.rc324855119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68935#discussion_r324862850
X-GitHub-Login: luc-tielen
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

Good point, I will fix this!

Yeah, the locally stored patch feels a little dirty. I can put a comment there that the patch should be removed once version is bumped & released.
