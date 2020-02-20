From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.notational-fzf-vim: patch plugin to fix missing runtime dependency
Date: Thu, 20 Feb 2020 23:15:10 +0000
Message-ID: <80657.rc382312000@nixpkgs.nixlore.dev>
In-Reply-To: <80657.rc382291267@nixpkgs.nixlore.dev>
References: <80657@nixpkgs.nixlore.dev> <80657.rc382291267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80657#discussion_r382312000
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/vim-plugins/overrides.nix b/pkgs/misc/vim-plugins/overrides.nix
> @@ -249,6 +252,10 @@ self: super: {
>    ncm2-ultisnips = super.ncm2-ultisnips.overrideAttrs(old: {
>      dependencies = with super; [ ultisnips ];
>    });
> +  
> +  notational-fzf-vim = super.notational-fzf-vim.overrideAttrs(old: {
> +    dependencies = with super; [ ripgrep fzf fzf-vim ];

If I recall correctly, `dependencies` is only supposed to be used for dependencies on other vim plugins. You probably want patch the plugin instead (hard-coding the ripgrep path or appending to `PATH`).
