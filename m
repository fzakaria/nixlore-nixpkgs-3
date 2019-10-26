From: "ersinakinci" <ersinakinci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vimPlugins.LeaderF: init at 2019-10-15
Date: Sat, 26 Oct 2019 17:24:22 +0000
Message-ID: <71972.rc339308351@nixpkgs.nixlore.dev>
In-Reply-To: <71972.rc339304243@nixpkgs.nixlore.dev>
References: <71972@nixpkgs.nixlore.dev> <71972.rc339304243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71972#discussion_r339308351
X-GitHub-Login: ersinakinci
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

@timokau, `$HOME` is accessed here when trying to get the `g:Lf_CacheDirectory` setting in vim: https://github.com/Yggdroot/LeaderF/blob/v1.21/autoload/lfMru.vim#L10. The default for that setting is `$HOME`, which is set to `/homeless-shelter` during the build.

A few lines later, the script attempts to create the directory pointed to by `g:Lf_CacheDirectory` if it doesn't already exist: https://github.com/Yggdroot/LeaderF/blob/v1.21/autoload/lfMru.vim#L13. This action sometimes fails during the build because the user often doesn't have permission to create `/homeless-shelter`. I assume that it would work if running as root, but we need to account for non-root users.

Besides, in this case, there isn't really a need to ensure that the cache directory exists. The error occurs when attempting to build `neovim` (and would probably affect `vim` builds, I assume, but I haven't checked) and the plugin is installed. The error _doesn't_ occur when trying to build this plugin. That's because the the invalid access occurs in the autoload script for the plugin. The plugin is simply being loaded during the course of opening `neovim` while `neovim` is being built, which triggers the autoload script, which in turn triggers the mkdir that results in a permission error (when building as a non-privileged user). Therefore, we don't actually need the cache dir because the error is being triggered when the plugin isn't really being used for anything; it serves no purpose in this context.
