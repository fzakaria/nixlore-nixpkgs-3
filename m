From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Fix vim-plugin dependencies
Date: Mon, 24 Dec 2018 22:15:59 +0000
Message-ID: <52767.rc243860423@nixpkgs.nixlore.dev>
In-Reply-To: <52767.rc243860059@nixpkgs.nixlore.dev>
References: <52767@nixpkgs.nixlore.dev> <52767.rc243860059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52767#discussion_r243860423
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/vim-plugins/vim-utils.nix b/pkgs/misc/vim-plugins/vim-utils.nix
> @@ -183,11 +195,11 @@ let
>        (let
>          knownPlugins = pathogen.knownPlugins or vimPlugins;
>  
> -        plugins = map (name: knownPlugins.${name}) (findDependenciesRecursively { inherit knownPlugins; names = pathogen.pluginNames; });

So `findDependenciesRecursively` will always return a list of derivations, even if you input a list of strings.
