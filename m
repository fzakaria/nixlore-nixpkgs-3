From: "dywedir" <dywedir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ripgrep: 0.7.1 -> 0.8.0, install shell completions
Date: Mon, 12 Feb 2018 23:57:12 +0000
Message-ID: <34888.rc167724631@nixpkgs.nixlore.dev>
In-Reply-To: <34888.rc167714476@nixpkgs.nixlore.dev>
References: <34888@nixpkgs.nixlore.dev> <34888.rc167714476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34888#discussion_r167724631
X-GitHub-Login: dywedir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/ripgrep/default.nix b/pkgs/tools/text/ripgrep/default.nix
> @@ -1,23 +1,28 @@
> [...]
>    preFixup = ''
>      mkdir -p "$out/man/man1"
> -    cp "$src/doc/rg.1" "$out/man/man1"
> +    cp target/release/build/ripgrep-*/out/rg.1 "$out/man/man1/"
> +
> +    mkdir -p "$out/share/"{bash-completion/completions,fish/completions,zsh/site-functions}
> +    cp target/release/build/ripgrep-*/out/rg.bash "$out/share/bash-completion/completions/"
> +    cp target/release/build/ripgrep-*/out/rg.fish "$out/share/fish/completions/"

Whoops, thanks!
