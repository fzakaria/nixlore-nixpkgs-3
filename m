From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vimPlugins.fzf-vim: automatically add fzfWrapper
Date: Mon, 25 Feb 2019 00:36:58 +0000
Message-ID: <52685.rc259651211@nixpkgs.nixlore.dev>
In-Reply-To: <52685.rc259295841@nixpkgs.nixlore.dev>
References: <52685@nixpkgs.nixlore.dev> <52685.rc259295841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52685#discussion_r259651211
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/vim-plugins/overrides.nix b/pkgs/misc/vim-plugins/overrides.nix
> @@ -27,6 +27,9 @@ self: super: {
>      dependencies = with super; [ vim-addon-manager ];
>    };
>  
> +  # Mainly used as a dependency for fzf-vim. Wraps the fzf program as a vim
> +  # plugin, since part of the fzf vim plugin is included in the main fzf
> +  # program.
>    fzfWrapper = buildVimPluginFrom2Nix {

In that case I'd keep `fzfWrapper` for now (at least) and do a proper deprecation phase.
