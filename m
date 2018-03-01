From: "lsix" <lsix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pgmanage: fix build
Date: Thu, 01 Mar 2018 14:14:55 +0000
Message-ID: <36164.rc171569508@nixpkgs.nixlore.dev>
In-Reply-To: <36164.rc171567621@nixpkgs.nixlore.dev>
References: <36164@nixpkgs.nixlore.dev> <36164.rc171567621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36164#discussion_r171569508
X-GitHub-Login: lsix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/pgmanage/default.nix b/pkgs/applications/misc/pgmanage/default.nix
> @@ -11,6 +11,10 @@ stdenv.mkDerivation rec {
>      sha256 = "0g9kvhs9b6kc1s7j90fqv71amiy9v0w5p906yfvl0j7pf3ayq35a";
>    };
>  
> +  patchPhase = ''
> +    sed -e "s~#!/bin/sh~#!$SHELL ~" -i src/configure

I did not know of patch Shebangs, I’ll look into it. Based on its name, it should do exactly what I expect it to do.
