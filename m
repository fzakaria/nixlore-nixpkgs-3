From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mkl: 2019.0.117 -> 2019.3.199
Date: Mon, 01 Apr 2019 18:42:26 +0000
Message-ID: <58689.rc271000655@nixpkgs.nixlore.dev>
In-Reply-To: <58689.patch.734c6c21cb77@nixpkgs.nixlore.dev>
References: <58689@nixpkgs.nixlore.dev> <58689.patch.734c6c21cb77@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58689#discussion_r271000655
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/math/mkl/default.nix b/pkgs/development/libraries/science/math/mkl/default.nix
> @@ -60,8 +60,8 @@ stdenvNoCC.mkDerivation rec {
>    outputHashAlgo = "sha256";
>    outputHashMode = "recursive";
>    outputHash = if stdenvNoCC.isDarwin
> -    then "00d49ls9vcjan1ngq2wx2q4p6lnm05zwh67hsmj7bnq43ykrfibw"
> -    else "1amagcaan0hk3x9v7gg03gkw02n066v4kmjb32yyzsy5rfrivb1a";
> +    then "00d49ls9vcjan1ngq2wx2q4p6lnm05zwh67hsmj7bnq44ykrfibw"

Last time I did this I changed the hash to all 0's to make it very clear that the Darwin one is busted until someone with a Mac computes it, which was done here: https://github.com/NixOS/nixpkgs/pull/52950

That said, it looks like @smaret is actively using the Mac version (https://github.com/NixOS/nixpkgs/pull/57947) and might be able to compute the Mac hash for this PR.
