From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vim_configurable: support managing plugins in "vim packages"
Date: Tue, 21 Feb 2017 23:56:28 +0000
Message-ID: <22776.rc102351009@nixpkgs.nixlore.dev>
In-Reply-To: <22776.patch.021a591dc4f7@nixpkgs.nixlore.dev>
References: <22776@nixpkgs.nixlore.dev> <22776.patch.021a591dc4f7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22776#discussion_r102351009
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/vim-plugins/vim-utils.nix b/pkgs/misc/vim-plugins/vim-utils.nix
> @@ -17,6 +17,17 @@ vim-with-plugins in PATH:
> [...]
>      '';
>  
> +    # store your plugins in Vim packages
> +    vimrcConfig.packages.myVimPackage = with pkgs.vimPlugins; {
> +      # loaded on launch
> +      start = [ youcompleteme fugitive ]
> +      # manually loadable by calling `:packadd $plugin-name`
> +      opt = [ phpCompletion elm-vim ]

missing `;` at the end.
