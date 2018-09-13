From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: fix `config.allowAliases = false` evaluation
Date: Thu, 13 Sep 2018 11:10:51 +0000
Message-ID: <46593.rc217345124@nixpkgs.nixlore.dev>
In-Reply-To: <46593.patch.f91a79ecc86c@nixpkgs.nixlore.dev>
References: <46593@nixpkgs.nixlore.dev> <46593.patch.f91a79ecc86c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46593#discussion_r217345124
X-GitHub-Login: Mic92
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

Do you have an idea how to rewrite this so it would fail to evaluate also when `allowAliases` has its default value? Otherwise we will see this also in future.
