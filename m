From: "rvolosatovs" <rvolosatovs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] neovim: generate remote plugin manifest
Date: Sun, 30 Dec 2018 20:54:37 +0000
Message-ID: <53084.rc244544930@nixpkgs.nixlore.dev>
In-Reply-To: <53084.patch.ab22e8cc9c8f@nixpkgs.nixlore.dev>
References: <53084@nixpkgs.nixlore.dev> <53084.patch.ab22e8cc9c8f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53084#discussion_r244544930
X-GitHub-Login: rvolosatovs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/neovim/wrapper.nix b/pkgs/applications/editors/neovim/wrapper.nix
> @@ -83,18 +82,29 @@ let
> [...]
> +        export NVIM_RPLUGIN_MANIFEST=$out/rplugin.vim
> +        if ! $out/bin/nvim -N -u ${vimUtils.vimrcFile (configure // { customRC = ""; })} -i NONE -n -E -s +UpdateRemotePlugins +quit!; then
> +          echo "Generating rplugin.vim failed!"
> +          exit 1
> +        fi
> +        unset NVIM_RPLUGIN_MANIFEST
> +
> +        # this relys on a patched neovim, see

`relays`
