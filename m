From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Fix vim-plugin dependencies
Date: Mon, 24 Dec 2018 22:12:55 +0000
Message-ID: <52767.rc243860216@nixpkgs.nixlore.dev>
In-Reply-To: <52767.rc243859893@nixpkgs.nixlore.dev>
References: <52767@nixpkgs.nixlore.dev> <52767.rc243859893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52767#discussion_r243860216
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

It would be covered if `ncm` was a dependency. I wasn't entirely sure if it should be, since I guess the ncm2-jedi provider could in theory be used by another completion plugin.

Also nvim-yarp is used directly, so its nicer to have it as an explicit dependency anyways.
