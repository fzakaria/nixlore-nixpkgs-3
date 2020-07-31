From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wrapNeovim: consolidate makeWrapper arguments and more
Date: Fri, 31 Jul 2020 08:33:14 +0000
Message-ID: <88110.rc463478687@nixpkgs.nixlore.dev>
In-Reply-To: <88110.rc463202206@nixpkgs.nixlore.dev>
References: <88110@nixpkgs.nixlore.dev> <88110.rc463202206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88110#discussion_r463478687
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/neovim/wrapper.nix b/pkgs/applications/editors/neovim/wrapper.nix
> @@ -55,44 +55,102 @@ let
> [...]
> +  # when postBuild is evaluated), we call makeWrapper once to generate a
> +  # wrapper with most arguments we need, excluding those that cause problems to
> +  # generate rplugin.vim, but still required for the final wrapper.
> +  finalMakeWrapperArgs = initialMakeWrapperArgs
> +    # this relies on a patched neovim, see
> +    # https://github.com/neovim/neovim/issues/9413
> +    ++ lib.optionals (configure != {}) [
> +      "--set" "NVIM_SYSTEM_RPLUGIN_MANIFEST" "$out/rplugin.vim"

> I'd appreciate if you tested new revisions of the PR :)

You're right, I was mostly dealing with inspecting the `./result/bin/nvim` and I forgot just that :sweat_smile:.
