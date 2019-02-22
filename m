From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vimPlugins.fzf-vim: automatically add fzfWrapper
Date: Fri, 22 Feb 2019 10:54:00 +0000
Message-ID: <52685.rc259295965@nixpkgs.nixlore.dev>
In-Reply-To: <52685.rc259295841@nixpkgs.nixlore.dev>
References: <52685@nixpkgs.nixlore.dev> <52685.rc259295841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52685#discussion_r259295965
X-GitHub-Login: Mic92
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

Just having `fzf-vim` there would create less confusion what the right package is.
