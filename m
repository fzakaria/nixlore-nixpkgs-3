From: "kevincox" <kevincox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vim plugins: add dracula theme
Date: Thu, 10 Nov 2016 21:16:04 +0000
Message-ID: <20313.rc87487080@nixpkgs.nixlore.dev>
In-Reply-To: <20313.patch.5dee508acff1@nixpkgs.nixlore.dev>
References: <20313@nixpkgs.nixlore.dev> <20313.patch.5dee508acff1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20313#discussion_r87487080
X-GitHub-Login: kevincox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/vim-plugins/default.nix b/pkgs/misc/vim-plugins/default.nix
> @@ -520,6 +520,16 @@ rec {
>  
>    };
>  
> +  dracula = buildVimPluginFrom2Nix { # created by nix#NixDerivation
> +    name = "dracula-2016-09-21";
> +    src = fetchgit {

Please use `fetchFromGitHub`
