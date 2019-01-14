From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vala_0_38, vala_0_40, vala_0_42: add configuration to disable graphviz (to reduce closure size)
Date: Mon, 14 Jan 2019 16:18:53 +0000
Message-ID: <53000.rc247557136@nixpkgs.nixlore.dev>
In-Reply-To: <53000.rc247556197@nixpkgs.nixlore.dev>
References: <53000@nixpkgs.nixlore.dev> <53000.rc247556197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53000#discussion_r247557136
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/vala/default.nix b/pkgs/development/compilers/vala/default.nix
> @@ -1,11 +1,46 @@
> [...]
> +
> +        # NOTE: the openembedded-core project doesn't have a patch for 0.40.12
> +        # or 0.42.4 just yet; we've fixed the single merge conflict in the
> +        # patches below and checked them in here.
> +        #     0.40.12: https://github.com/openembedded/openembedded-core/raw/8553c52f174af4c8c433c543f806f5ed5c1ec48c/meta/recipes-devtools/vala/vala/disable-graphviz.patch
> +        #     0.42.4:  https://github.com/openembedded/openembedded-core/raw/dfbbff39cfd413510abbd60930232a9c6b35d765/meta/recipes-devtools/vala/vala/disable-graphviz.patch
> +        "0.40" = ./disable-graphviz-0.40.12.patch;
> +        "0.42" = ./disable-graphviz-0.42.4.patch;

 >NOTE: the openembedded-core project doesn't have a patch for 0.40.12
  or 0.42.4 just yet; **we've fixed the single merge conflict in the
 patches below and checked them in here**.
