From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Fix vim-plugin dependencies
Date: Mon, 24 Dec 2018 22:06:56 +0000
Message-ID: <52767.rc243860059@nixpkgs.nixlore.dev>
In-Reply-To: <52767.patch.96b63961017f@nixpkgs.nixlore.dev>
References: <52767@nixpkgs.nixlore.dev> <52767.patch.96b63961017f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52767#discussion_r243860059
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/vim-plugins/vim-utils.nix b/pkgs/misc/vim-plugins/vim-utils.nix
> @@ -183,11 +195,11 @@ let
>        (let
>          knownPlugins = pathogen.knownPlugins or vimPlugins;
>  
> -        plugins = map (name: knownPlugins.${name}) (findDependenciesRecursively { inherit knownPlugins; names = pathogen.pluginNames; });

For users outside of nixpkgs we should leave at least an assertion, when they still use strings here.
