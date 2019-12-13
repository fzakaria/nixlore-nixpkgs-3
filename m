From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zsh-history: Add tests
Date: Fri, 13 Dec 2019 23:13:18 +0000
Message-ID: <75625.rc357867175@nixpkgs.nixlore.dev>
In-Reply-To: <75625.patch.c98d54a3e9ff@nixpkgs.nixlore.dev>
References: <75625@nixpkgs.nixlore.dev> <75625.patch.c98d54a3e9ff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75625#discussion_r357867175
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/zsh-history.nix b/nixos/tests/zsh-history.nix
> @@ -0,0 +1,38 @@
> [...]
> +    # Login
> +    default.wait_until_tty_matches(1, "login: ")
> +    default.send_chars("root\n")
> +    default.wait_until_tty_matches(1, "login: root")
> +
> +    # Launch a zsh shell. This should also load the zsh history code
> +    default.send_chars("zsh\n")
> +    default.wait_until_tty_matches(1, "root@default>")

Can we set the default shell to zsh to remove this intermediary step?
Maybe it's https://nixos.org/nixos/options.html#users.defaultusershell, though I'm not entirely sure that will effect root.
