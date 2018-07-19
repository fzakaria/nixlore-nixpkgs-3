From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] vim-plugins: updates, add few plugins I use, colorschemes
Date: Thu, 19 Jul 2018 21:30:33 +0000
Message-ID: <43822.rc203878940@nixpkgs.nixlore.dev>
In-Reply-To: <43822.rc203865835@nixpkgs.nixlore.dev>
References: <43822@nixpkgs.nixlore.dev> <43822.rc203865835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43822#discussion_r203878940
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/vim-plugins/default.nix b/pkgs/misc/vim-plugins/default.nix
> @@ -19,8 +19,9 @@ let
>  
>  
>  # TL;DR
> -# Add your plugin to ./vim-plugin-names
> -# Regenerate via `nix-shell -I nixpkgs=/path/to/your/local/fork -p vimPlugins.pluginnames2nix --command "vim-plugin-names-to-nix +'w result' +qall"`
> +# * Add your plugin to ./vim-plugin-names
> +#   * sort -df ./vim-plugin-names > sorted && mv sorted vim-plugin-names
> +# * Regenerate via `nix-shell -I nixpkgs=/path/to/your/local/fork -p vimPlugins.pluginnames2nix --command "vim-plugin-names-to-nix +silent +'x! result'"`

Nice! We might be able to close https://github.com/NixOS/nixpkgs/issues/38748 then.
