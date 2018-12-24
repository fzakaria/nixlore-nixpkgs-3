From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Fix vim-plugin dependencies
Date: Mon, 24 Dec 2018 22:32:23 +0000
Message-ID: <52767.rc243860829@nixpkgs.nixlore.dev>
In-Reply-To: <52767.rc243859893@nixpkgs.nixlore.dev>
References: <52767@nixpkgs.nixlore.dev> <52767.rc243859893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52767#discussion_r243860829
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/vim-plugins/overrides.nix b/pkgs/misc/vim-plugins/overrides.nix
> @@ -177,6 +177,11 @@ with generated;
>      dependencies = ["nvim-yarp"];
>    });
>  
> +  ncm2-jedi = ncm2-jedi.overrideAttrs(old: {
> +    dependencies = ["nvim-yarp"];

It uses also ncm2's api: https://github.com/ncm2/ncm2-jedi/blob/0418d5ca8d4fe6996500eb04517a946f7de83d34/autoload/ncm2_jedi.vim#L37
