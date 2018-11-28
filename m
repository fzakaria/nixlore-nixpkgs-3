From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Adding pkgsStatic: a fully static overlay
Date: Wed, 28 Nov 2018 19:12:40 +0000
Message-ID: <48803.rc237222576@nixpkgs.nixlore.dev>
In-Reply-To: <48803.rc237214151@nixpkgs.nixlore.dev>
References: <48803@nixpkgs.nixlore.dev> <48803.rc237214151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48803#discussion_r237222576
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/cross/default.nix b/pkgs/stdenv/cross/default.nix
> @@ -48,14 +51,17 @@ in lib.init bootStages ++ [
> [...]
>  
>        extraNativeBuildInputs = old.extraNativeBuildInputs
>          ++ lib.optionals
>               (hostPlatform.isLinux && !buildPlatform.isLinux)
>               [ buildPackages.patchelf buildPackages.paxctl ]
> +        ++ lib.optionals
> +             (hostPlatform.isDarwin && buildPlatform.isDarwin)
> +             [ buildPackages.clang ]

We are using gcc for all cross stuff. But, gcc alone can't build binaries for some reason. It needs to call clang at some point.
