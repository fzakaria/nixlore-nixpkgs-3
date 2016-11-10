From: "kevincox" <kevincox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vim plugins: add dracula theme
Date: Thu, 10 Nov 2016 21:16:17 +0000
Message-ID: <20313.rc87487117@nixpkgs.nixlore.dev>
In-Reply-To: <20313.patch.5dee508acff1@nixpkgs.nixlore.dev>
References: <20313@nixpkgs.nixlore.dev> <20313.patch.5dee508acff1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20313#discussion_r87487117
X-GitHub-Login: kevincox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/vim-plugins/default.nix b/pkgs/misc/vim-plugins/default.nix
> @@ -520,6 +520,16 @@ rec {
> [...]
> +  dracula = buildVimPluginFrom2Nix { # created by nix#NixDerivation
> +    name = "dracula-2016-09-21";
> +    src = fetchgit {
> +      url = "git://github.com/dracula/vim";
> +      rev = "926dfbab01128322f6326bdd10de2856b1fa3232";
> +      sha256 = "1kqd367qa2dnz3qf10lyw7hacahylc94axc6f6f5nw4cklm1g8yv";
> +    };
> +    dependencies = [];

Can you remove this attribute?
