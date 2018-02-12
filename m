From: "jlesquembre" <jlesquembre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ripgrep: 0.7.1 -> 0.8.0, install shell completions
Date: Mon, 12 Feb 2018 23:01:34 +0000
Message-ID: <34888.rc167714476@nixpkgs.nixlore.dev>
In-Reply-To: <34888.patch.d0501e96ba0b@nixpkgs.nixlore.dev>
References: <34888@nixpkgs.nixlore.dev> <34888.patch.d0501e96ba0b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34888#discussion_r167714476
X-GitHub-Login: jlesquembre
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

Can you install the fish completions on `/share/fish/vendor_completions.d/` ? It's where they are expected: https://github.com/NixOS/nixpkgs/blob/57707ea2caf1b1898c7f8bec59372052ed7e2146/nixos/modules/programs/fish.nix#L168-L172
