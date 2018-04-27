From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] A selection of cross-compiling fixes
Date: Fri, 27 Apr 2018 15:11:21 +0000
Message-ID: <39420.rc184717667@nixpkgs.nixlore.dev>
In-Reply-To: <39420.rc183870866@nixpkgs.nixlore.dev>
References: <39420@nixpkgs.nixlore.dev> <39420.rc183870866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39420#discussion_r184717667
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/runit/default.nix b/pkgs/tools/system/runit/default.nix
> @@ -34,8 +38,10 @@ stdenv.mkDerivation rec {
>      cd src
>  
>      # Both of these are originally hard-coded to gcc
> -    echo cc > conf-cc
> -    echo cc > conf-ld
> +    echo ${stdenv.cc.targetPrefix}cc > conf-cc
> +    echo ${stdenv.cc.targetPrefix}cc > conf-ld
> +    export AR=${stdenv.cc.targetPrefix}ar

Oh good point
