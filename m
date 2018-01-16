From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] {llvm,clang}-{4,5}: don't rebuild entire projects just to get manpages
Date: Tue, 16 Jan 2018 20:24:54 +0000
Message-ID: <33948.rc161876382@nixpkgs.nixlore.dev>
In-Reply-To: <33948.rc161874162@nixpkgs.nixlore.dev>
References: <33948@nixpkgs.nixlore.dev> <33948.rc161874162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33948#discussion_r161876382
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/4/default.nix b/pkgs/development/compilers/llvm/4/default.nix
> @@ -20,7 +20,7 @@ let
>    # Add man output without introducing extra dependencies.
>    overrideManOutput = drv:
>      let drv-manpages = drv.override { enableManpages = true; }; in
> -    drv // { man = drv-manpages.man; /*outputs = drv.outputs ++ ["man"];*/ };
> +    drv // { man = drv-manpages.out; /*outputs = drv.outputs ++ ["man"];*/ };

It's less painful, as the pages are relatively cheap to build.  I suppose it can be useful for uniformity (e.g. `programs.man.enable` in `configuration.nix`).
