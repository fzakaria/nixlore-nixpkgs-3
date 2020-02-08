From: "clkamp" <clkamp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gi-gdkx11: restrict to versions below 4
Date: Sat, 08 Feb 2020 11:36:22 +0000
Message-ID: <79525.rc376704988@nixpkgs.nixlore.dev>
In-Reply-To: <79525.rc376704020@nixpkgs.nixlore.dev>
References: <79525@nixpkgs.nixlore.dev> <79525.rc376704020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79525#discussion_r376704988
X-GitHub-Login: clkamp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix.yaml
> @@ -69,6 +69,8 @@ core-packages:
>  default-package-overrides:
>    # pandoc-2.9 does not accept the 0.3 version yet
>    - doclayout < 0.3
> +  # gdk 4 is not provided
> +  - gi-gdkx11 < 4

Sorry, it comment is a bit misleading, (and there is a typo it should be `gtk4`) better would be gtk4 is still in development (see https://github.com/haskell-gi/haskell-gi/issues/269#issuecomment-569453210)

I'll correct that and update the pull request
