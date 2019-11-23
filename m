From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apple_sdk: broken link update
Date: Sat, 23 Nov 2019 20:44:23 +0000
Message-ID: <73984.c557831276@nixpkgs.nixlore.dev>
In-Reply-To: <73984@nixpkgs.nixlore.dev>
References: <73984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73984#issuecomment-557831276
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Are you sure you reproduced it correctly? This is exactly what happens in the stdenv.
>
> ```
> $ nix-build '<nix/fetchurl.nix>' --argstr url "http://swcdn.apple.com/content/downloads/33/36/041-90419-A_7JJ4H9ZHO2/xs88ob5wjz6riz7g6764twblnvksusg4ps/DevSDK_OSX1012.pkg" --argstr sha256 0000000000000000000000000000000000000000000000000000 --option substituters ''
> these derivations will be built:
>   /nix/store/9fsd57072mqsja7sir5a8yvx3djy0dkk-DevSDK_OSX1012.pkg.drv
> building '/nix/store/9fsd57072mqsja7sir5a8yvx3djy0dkk-DevSDK_OSX1012.pkg.drv'...
> hash mismatch in fixed-output derivation '/nix/store/hxgqrabm865wl8nglyp6cw2g858nf0b2-DevSDK_OSX1012.pkg':
>   wanted: sha256:0000000000000000000000000000000000000000000000000000
>   got:    sha256:13xq34sb7383b37hwy076gnhf96prpk1b4087p87xnwswxbrisih
> error: build of '/nix/store/9fsd57072mqsja7sir5a8yvx3djy0dkk-DevSDK_OSX1012.pkg.drv' failed
> ```
This agrees with what I observe:
> ```
>   wanted: sha256:1sggc70rypqwcjwr7ciavw8sczwll16cwqxdxrbw7r2qvy3b0nhx
>   got:    sha256:13xq34sb7383b37hwy076gnhf96prpk1b4087p87xnwswxbrisih
> ```
