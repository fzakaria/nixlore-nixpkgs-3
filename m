From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cinnamon.*: add licenses
Date: Wed, 22 Jan 2020 21:55:24 +0000
Message-ID: <78260.rc369825365@nixpkgs.nixlore.dev>
In-Reply-To: <78260.patch.7d7232432176@nixpkgs.nixlore.dev>
References: <78260@nixpkgs.nixlore.dev> <78260.patch.7d7232432176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78260#discussion_r369825365
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/cinnamon/cjs/default.nix b/pkgs/desktops/cinnamon/cjs/default.nix
> @@ -78,6 +78,7 @@ stdenv.mkDerivation rec {
>        This module contains JavaScript bindings based on gobject-introspection.
>      '';
>  
> +    license = [ licenses.gpl2 licenses.lgpl2 ];

the licensing here is pretty hairy
```suggestion
    license = with licenses; [
     gpl2Plus
     lgpl2Plus
     mit
     mpl11
   ];
```

found from looking at preambles in source files https://github.com/linuxmint/cjs/blob/050b695891944a4fa6c30f7aefbfdaf5b1cb0b4a/modules/_legacy.js#L8 (many)
