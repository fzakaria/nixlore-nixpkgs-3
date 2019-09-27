From: "kampka" <kampka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] zsh-history: init at unstable-2019-08-29
Date: Fri, 27 Sep 2019 12:25:51 +0000
Message-ID: <67670.rc329046173@nixpkgs.nixlore.dev>
In-Reply-To: <67670.rc328082419@nixpkgs.nixlore.dev>
References: <67670@nixpkgs.nixlore.dev> <67670.rc328082419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67670#discussion_r329046173
X-GitHub-Login: kampka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/zsh/zsh-history/default.nix b/pkgs/shells/zsh/zsh-history/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +  goDeps = ./deps.nix;
> +  goPackagePath = "history";
> +
> +  preConfigure = ''
> +    # Extract the source
> +    mkdir -p "$NIX_BUILD_TOP/go/src/github.com/b4b4r07"
> +    cp -a $NIX_BUILD_TOP/source "$NIX_BUILD_TOP/go/src/github.com/b4b4r07/history"
> +    export GOPATH=$NIX_BUILD_TOP/go/src/github.com/b4b4r07/history:$GOPATH

Indeed it does. Refactored accordingly.
