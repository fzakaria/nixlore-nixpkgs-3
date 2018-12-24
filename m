From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Fix vim-plugin dependencies
Date: Mon, 24 Dec 2018 22:01:28 +0000
Message-ID: <52767.rc243859893@nixpkgs.nixlore.dev>
In-Reply-To: <52767.patch.58b4351b38b3@nixpkgs.nixlore.dev>
References: <52767@nixpkgs.nixlore.dev> <52767.patch.58b4351b38b3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52767#discussion_r243859893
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

Is this not covered by `ncm2` already or is there a way to use ncm2-jedi without?
