From: "scolobb" <scolobb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] oh-my-zsh: changed example command
Date: Mon, 24 Apr 2017 10:20:14 +0000
Message-ID: <25163.rc112911238@nixpkgs.nixlore.dev>
In-Reply-To: <25163.rc112909793@nixpkgs.nixlore.dev>
References: <25163@nixpkgs.nixlore.dev> <25163.rc112909793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25163#discussion_r112911238
X-GitHub-Login: scolobb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/oh-my-zsh/default.nix b/pkgs/shells/oh-my-zsh/default.nix
> @@ -64,7 +64,7 @@ stdenv.mkDerivation rec {
>    To copy the Oh My Zsh configuration file to your home directory, run
>    the following command:
>  
> -    $ cp -v $(nix-env -q --out-path oh-my-zsh-git | cut -d' ' -f3)/share/oh-my-zsh/templates/zshrc.zsh-template ~/.zshrc
> +    $ cp -v $(nix-env -q --out-path oh-my-zsh | cut -d' ' -f3)/share/oh-my-zsh/templates/zshrc.zsh-template ~/.zshrc

Ah, that looks very good! Actually, better than then having a separate `oh-my-zsh` package.

@NeQuissimus, what do you think?  Should we drop this package in favour of the module?
