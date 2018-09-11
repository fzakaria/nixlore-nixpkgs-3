From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] misc pkgs: Darwin -> Linux cross compilation
Date: Tue, 11 Sep 2018 18:16:41 +0000
Message-ID: <46534.rc216769477@nixpkgs.nixlore.dev>
In-Reply-To: <46534@nixpkgs.nixlore.dev>
References: <46534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46534#discussion_r216769477
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/cross/default.nix b/pkgs/stdenv/cross/default.nix
> @@ -53,12 +53,15 @@ in lib.init bootStages ++ [
>             else buildPackages.gcc;
>  
>        extraNativeBuildInputs = old.extraNativeBuildInputs
> +        ++ lib.optionals
> +             (hostPlatform.isLinux && !buildPlatform.isLinux)
> +             [ buildPackages.patchelf buildPackages.paxctl ]
> +        ++ lib.optional
> +             (let f = p: !p.isx86 || p.libc == "musl"; in f hostPlatform && !(f buildPlatform))

This seems a little bit too much. I think I would prefer the more verbose: ```(!hostPlatform.isx86 || hostPlatform.libc == "musl" && !(!buildPlatform.isx86 || buildPlatform.libc == "musl")```. Would it hurt to just do this everywhere? It's just a hook so maybe it's smart enough to avoid the conditional completely?
