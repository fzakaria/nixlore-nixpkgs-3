From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wrapNeovim: consolidate makeWrapper arguments and more
Date: Wed, 29 Jul 2020 12:38:14 +0000
Message-ID: <88110.rc462265458@nixpkgs.nixlore.dev>
In-Reply-To: <88110.patch.85f6da6eed93@nixpkgs.nixlore.dev>
References: <88110@nixpkgs.nixlore.dev> <88110.patch.85f6da6eed93@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88110#discussion_r462265458
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/neovim/wrapper.nix b/pkgs/applications/editors/neovim/wrapper.nix
> @@ -110,7 +128,7 @@ let
>          # (swap/viminfo) and redirect errors to stderr.
>          # Only display the log on error since it will contain a few normally
>          # irrelevant messages.
> -        if ! $out/bin/nvim \
> +        if ! "${neovim}/bin/nvim" \

This changes it to call the unwrapped neovim, whereas previously it was wrapped with access to node/python/ruby. Does it matter for this not to be the case anymore for rplugin.vim generation?
