From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vimPlugins.LeaderF: init at 2019-10-15
Date: Mon, 28 Oct 2019 11:55:07 +0000
Message-ID: <71972.rc339523953@nixpkgs.nixlore.dev>
In-Reply-To: <71972.rc339304243@nixpkgs.nixlore.dev>
References: <71972@nixpkgs.nixlore.dev> <71972.rc339304243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71972#discussion_r339523953
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/vim-plugins/overrides.nix b/pkgs/misc/vim-plugins/overrides.nix
> @@ -213,6 +213,29 @@ self: super: {
> [...]
> +    '';
> +    # HACK: Installing this plugin triggers Vim/Neovim to reload along with
> +    # this plugin, which triggers autoload/lfMru.vim to load, which in turn
> +    # attempts to read the g:Lf_CacheDirectory setting. That setting is set to
> +    # $HOME, which during the build points to the non-existent
> +    # /homeless-shelter. lfMru.vim tries to create the directory but lacks
> +    # sufficient permissions, so this code forces g:Lf_CacheDirectory to point
> +    # to $TMPDIR only when $HOME == /homeless-shelter, i.e., only during builds.

Ah, that sounds like the remote manifest generation is the issue. Neovim is launched with a minimal vimrc (that just includes the plugins) during build to generate the remote plugin manifest.

If that is the case, other plugins are likely to have similar issues. Maybe it would be better to create a home directory for the manifest generation. Could you try adding `export HOME="$(mktemp  -d)"` before the manifest generation in `pkgs/applications/editors/neovim/wrapper.nix`? Please also add a short comment that explains why it is necessary.
