From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] Add licenses
Date: Thu, 18 Oct 2018 11:55:03 +0000
Message-ID: <48638.rc226274642@nixpkgs.nixlore.dev>
In-Reply-To: <48638.rc226090835@nixpkgs.nixlore.dev>
References: <48638@nixpkgs.nixlore.dev> <48638.rc226090835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48638#discussion_r226274642
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libiodbc/default.nix b/pkgs/development/libraries/libiodbc/default.nix
> @@ -17,9 +17,10 @@ stdenv.mkDerivation rec {
> [...]
>  
> -  meta = {
> +  meta = with stdenv.lib; {
>      description = "iODBC driver manager";
>      homepage = http://www.iodbc.org;
> -    platforms = stdenv.lib.platforms.unix;
> +    platforms = platforms.unix;
> +    license = licenses.bsd3;

The meaning of a list of licenses is not clearly defined. One could interpret it as dual licensing ("pick one") or the collection different licenses used within the package ("all apply", what it means in the majority of cases). To make it even more complicated: a lot of libraries come with a set tools and the library has for example a LGPL license and the tools have  a GPL license. 
There is no way of telling what the list means just by looking at `meta.license` alone.

The reason why I picked one was an earlier discussion with a similar dual licensing constellation: https://github.com/NixOS/nixpkgs/pull/45282#discussion_r211084863
