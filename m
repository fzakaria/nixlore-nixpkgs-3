From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vimPlugins.fzf-vim: automatically add fzfWrapper
Date: Tue, 19 Feb 2019 16:06:37 +0000
Message-ID: <52685.rc258109966@nixpkgs.nixlore.dev>
In-Reply-To: <52685.patch.d55e92dd2e8f@nixpkgs.nixlore.dev>
References: <52685@nixpkgs.nixlore.dev> <52685.patch.d55e92dd2e8f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52685#discussion_r258109966
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/vim-plugins/overrides.nix b/pkgs/misc/vim-plugins/overrides.nix
> @@ -173,6 +176,10 @@ self: super: {
>      dependencies = with super; [ ultisnips ];
>    });
>  
> +  fzf-vim = super.fzf-vim.overrideAttrs(old: {
> +    dependencies = with super; [ fzfWrapper ];

This breaks evaluation with the following message (since `fzfWrapper` is in the same overlay):

```
error: undefined variable 'fzfWrapper' at /home/ma27/Projects/nixpkgs/pkgs/misc/vim-plugins/overrides.nix:180:34
(use '--show-trace' to show detailed location information)
```
