From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vimPlugins: generated.nix as an overlay
Date: Mon, 17 May 2021 11:08:08 +0000
Message-ID: <83809.c842234621@nixpkgs.nixlore.dev>
In-Reply-To: <83809@nixpkgs.nixlore.dev>
References: <83809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83809#issuecomment-842234621
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think the following overlay should work
> 
> ```
> final: prev: {
>           vimPlugins = prev.vimPlugins.extend (
>             final2: prev2: {
>               octo-nvim = prev.buildVimPluginFrom2Nix {
>                 pname = "octo-nvim";
>                 version = "2021-05-06";
>                 src = prev.fetchFromGitHub {
>                   owner = "pwntester";
>                   repo = "octo.nvim";
>                   rev = "d92a7352516f06a457cbf8812b173abc319f7882";
>                   sha256 = "1xvj3p32nzcn8rv2hscmj8sn8bfm1s2r5j1cwwnkl4zbqdbd4k5f";
>                 };
>                 meta.homepage = "https://github.com/pwntester/octo.nvim/";
>               };
>             }
> 
>           );
>         };
> ```
> 
> but as soon as I uncomment it nix crashes:
> `/run/current-system/sw/bin/nixos-rebuild: line 474: 2329477 Segmentation fault (core dumped) nix "${flakeFlags[@]}" build "$flake#$flakeAttr.config.system.build.toplevel" "${extraBuildFlags[@]}" "${lockFlags[@]}"`.
> So I would be tempted to merge now and I will add the doc once those crashes go away ?

Maybe a stackoverflow (because of infinite recursion)?
