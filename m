From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wrapNeovim: consolidate makeWrapper arguments and more
Date: Thu, 30 Jul 2020 01:01:19 +0000
Message-ID: <88110.rc462673442@nixpkgs.nixlore.dev>
In-Reply-To: <88110.rc462265458@nixpkgs.nixlore.dev>
References: <88110@nixpkgs.nixlore.dev> <88110.rc462265458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88110#discussion_r462673442
X-GitHub-Login: doronbehar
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

> The double-wrapping can't be removed this easily, because the previous code actually calls nvim to generate rplugin.vim after the first but before the second wrapping.

Indeed it isn't tricky at all. I didn't fully understand at first the functionality the wrapper should offer. I think I've finally managed to do it properly now. Currently `rplugin.vim` is generated at the end, as in the original design, and I've split the "calculation" of the flags to clean-nvim-flags vs `makeWrapperArgs` so that I _do_ call `${neovim}/bin/nvim` but with the flags and the environment the same as used in the wrapper (besides `NVIM_SYSTEM_RPLUGIN_MANIFEST` of course which _shouldn't_ be used along with `NVIM_RPLUGIN_MANIFEST`).
