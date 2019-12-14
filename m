From: "kampka" <kampka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zsh-history: Add tests
Date: Sat, 14 Dec 2019 09:59:35 +0000
Message-ID: <75625.rc357908516@nixpkgs.nixlore.dev>
In-Reply-To: <75625.rc357867175@nixpkgs.nixlore.dev>
References: <75625@nixpkgs.nixlore.dev> <75625.rc357867175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75625#discussion_r357908516
X-GitHub-Login: kampka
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

Seems to work, fixed.
