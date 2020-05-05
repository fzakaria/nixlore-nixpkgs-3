From: "drewrisinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fira-code-symbols: 20160811 -> 20191205
Date: Tue, 05 May 2020 13:00:47 +0000
Message-ID: <75034.rc420089510@nixpkgs.nixlore.dev>
In-Reply-To: <75034.patch.bffeb3c859a6@nixpkgs.nixlore.dev>
References: <75034@nixpkgs.nixlore.dev> <75034.patch.bffeb3c859a6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75034#discussion_r420089510
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/fira-code/symbols.nix b/pkgs/data/fonts/fira-code/symbols.nix
> @@ -1,26 +1,36 @@
> -{ stdenv, fetchzip }:
> +{ stdenv, fira-code, python3, fontforge }:
>  
> -fetchzip {
> -  name = "fira-code-symbols-20160811";
> +let pythonEnv = python3.withPackages (p: [ p.fontforge ]);

I honestly don't know whether this is best practice. This feels a little wrong to me to build a python environment for building an in-tree dependency...

Maybe something like this would work:
* add pythonFontForge as a dependency (set equal to python3Packages.fontforge in calling package)
* Add pythonFontForge to nativeBuildInputs
* check that the fontforge package is available in buildphase (something like ``python -m fontforge``)

Just guessing here.
