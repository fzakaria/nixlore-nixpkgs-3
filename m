From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Fix vim-plugin dependencies
Date: Mon, 24 Dec 2018 22:42:51 +0000
Message-ID: <52767.rc243861045@nixpkgs.nixlore.dev>
In-Reply-To: <52767.rc243859893@nixpkgs.nixlore.dev>
References: <52767@nixpkgs.nixlore.dev> <52767.rc243859893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52767#discussion_r243861045
X-GitHub-Login: timokau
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

Thats convincing. I added a dependency to ncm2 (still keeping the nvim-yarp dependency because it is also a direct dependency, although it does not matter in practice).
