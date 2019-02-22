From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vimPlugins.fzf-vim: automatically add fzfWrapper
Date: Fri, 22 Feb 2019 19:39:46 +0000
Message-ID: <52685.rc259484416@nixpkgs.nixlore.dev>
In-Reply-To: <52685.rc259295841@nixpkgs.nixlore.dev>
References: <52685@nixpkgs.nixlore.dev> <52685.rc259295841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52685#discussion_r259484416
X-GitHub-Login: timokau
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

I think it makes sense to keep it because

1. Backwards compatibility. No need to break the configuration of some users who have added `fzfWrapper`.
2. According to [upstream's readme](https://github.com/junegunn/fzf.vim):

> fzf in itself is not a Vim plugin, and the official repository only provides the basic wrapper function for Vim and it's up to the users to write their own Vim commands with it

So that sounds like `fzfWrapper` is intended to be used by end-users. To be honest I doubt that there are many users that do this, but it makes sense to support.
