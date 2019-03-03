From: "hhm0" <hhm0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] toybox: install all binary links in one directory
Date: Sun, 03 Mar 2019 21:36:35 +0000
Message-ID: <56556.c469066916@nixpkgs.nixlore.dev>
In-Reply-To: <56556@nixpkgs.nixlore.dev>
References: <56556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56556#issuecomment-469066916
X-GitHub-Login: hhm0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> You need this to make it work correctly:
> 
> ```diff
> diff --git a/pkgs/tools/misc/toybox/default.nix b/pkgs/tools/misc/toybox/default.nix
> index ef493de609c..fe6732fa10f 100644
> --- a/pkgs/tools/misc/toybox/default.nix
> +++ b/pkgs/tools/misc/toybox/default.nix
> @@ -43,7 +43,7 @@ stdenv.mkDerivation rec {
>      make oldconfig
>    '';
>  
> -  makeFlags = [ "PREFIX=$(out)" ] ++ lib.optional enableStatic "LDFLAGS=--static";
> +  makeFlags = [ "PREFIX=$(out)/bin" ] ++ lib.optional enableStatic "LDFLAGS=--static";
>  
>    installTargets = "install_flat";
> ```

@Infinisil Integrated this. Thanks for the help!

I also made a few other small fixes, as detailed in the commit message.
