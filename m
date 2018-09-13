From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: fix `config.allowAliases = false` evaluation
Date: Thu, 13 Sep 2018 13:52:49 +0000
Message-ID: <46593.rc217391726@nixpkgs.nixlore.dev>
In-Reply-To: <46593.rc217345124@nixpkgs.nixlore.dev>
References: <46593@nixpkgs.nixlore.dev> <46593.rc217345124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46593#discussion_r217391726
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/vim-plugins/default.nix b/pkgs/misc/vim-plugins/default.nix
> @@ -309,7 +309,7 @@ self = generated // (with generated; {
>      '';
>    });
>  
> -  yankring = yankring.overrideAttrs(old: {
> +  YankRing-vim = YankRing-vim.overrideAttrs(old: {

Yes, we can do something like is done with `top-level/aliases.nix`. I will look into this, since I want to use this configuration option with r-ryantm/nixpkgs-update and it would be nice to not have to fix it all the time.
