From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Fix vim-plugin dependencies
Date: Mon, 24 Dec 2018 22:14:31 +0000
Message-ID: <52767.rc243860239@nixpkgs.nixlore.dev>
In-Reply-To: <52767.rc243860059@nixpkgs.nixlore.dev>
References: <52767@nixpkgs.nixlore.dev> <52767.rc243860059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52767#discussion_r243860239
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

Strings are explicitly still supported where they were before. As much as I wish we could just remove that, that would break a lot of configs.

Strings are handled in the `transitiveClosure` function which takes an optional `knownPlugins` to resolve them.
