From: "JohnAZoidberg" <JohnAZoidberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] zsh-history: init at unstable-2019-08-29
Date: Sat, 28 Sep 2019 08:03:58 +0000
Message-ID: <67670.rc329301757@nixpkgs.nixlore.dev>
In-Reply-To: <67670.patch.0bfefb091376@nixpkgs.nixlore.dev>
References: <67670@nixpkgs.nixlore.dev> <67670.patch.0bfefb091376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67670#discussion_r329301757
X-GitHub-Login: JohnAZoidberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/zsh/zsh-history/default.nix b/pkgs/shells/zsh/zsh-history/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +
> +  goDeps = ./deps.nix;
> +  goPackagePath = "github.com/b4b4r07/history";
> +
> +  postInstall = ''
> +    install -d $out/share
> +    cp -r $NIX_BUILD_TOP/go/src/${goPackagePath}/misc/* $out/share
> +    cp -r $out/share/zsh/completions $out/share/zsh/site-functions

You can do this using the `installShellCompletion` function, documented [here](https://hydra.nixos.org/job/nixpkgs/trunk/manual/latest/download/nixpkgs/manual.html)

Upstream seems to also have some fish functions, which might be good to install.
