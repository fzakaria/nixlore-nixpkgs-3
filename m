From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wrapNeovim: consolidate makeWrapper arguments and more
Date: Tue, 28 Jul 2020 01:48:55 +0000
Message-ID: <88110.rc461268969@nixpkgs.nixlore.dev>
In-Reply-To: <88110.patch.85f6da6eed93@nixpkgs.nixlore.dev>
References: <88110@nixpkgs.nixlore.dev> <88110.patch.85f6da6eed93@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88110#discussion_r461268969
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/neovim/wrapper.nix b/pkgs/applications/editors/neovim/wrapper.nix
> @@ -119,22 +164,17 @@ let
>            echo -e "\nGenerating rplugin.vim failed!"

The double-wrapping can't be removed this easily, because the previous code actually calls `nvim` to generate `rplugin.vim` after the first but before the second wrapping. And the second wrapping then wraps it again with that very `rplugin.vim` that was generated.

What could be done to not double-wrap is to first wrap it with the first set of computed arguments, call it for generating the `rplugin.vim`, then wrap the completely unwrapped neovim again with the same set of computed arguments plus the additional two ones for `rplugin.vim` and the `-u`.
