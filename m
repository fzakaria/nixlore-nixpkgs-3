From: "Enteee" <Enteee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] hopper: fix libxml2 dynamic linking issue
Date: Wed, 11 Dec 2019 18:36:42 +0000
Message-ID: <75522.rc356765545@nixpkgs.nixlore.dev>
In-Reply-To: <75522.rc356759787@nixpkgs.nixlore.dev>
References: <75522@nixpkgs.nixlore.dev> <75522.rc356759787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75522#discussion_r356765545
X-GitHub-Login: Enteee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/analysis/hopper/default.nix b/pkgs/development/tools/analysis/hopper/default.nix
> @@ -1,6 +1,21 @@
> [...]
> +    zlib
> +    xlibs.libX11.out
> +    xorg_sys_opengl.out
> +    xlibs.libXrender.out
> +    gcc-unwrapped.lib
> +  ];
> +
> +in mkDerivation rec {

[Afaik, and according to the docs: yes](https://nixos.org/nixpkgs/manual/#sec-language-qt)

> Use mkDerivation instead of stdenv.mkDerivation. mkDerivation is a wrapper around stdenv.mkDerivation which applies some Qt-specific settings. This deriver accepts the same arguments as stdenv.mkDerivation; refer to Chapter 6, The Standard Environment for details.
>
> To use another deriver instead of stdenv.mkDerivation, use mkDerivationWith:
> 
>```
>mkDerivationWith myDeriver {
>  # ...
>}
>```
