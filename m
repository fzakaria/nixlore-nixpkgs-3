From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] (compilers): add version and pname
Date: Fri, 25 Oct 2019 20:08:07 +0000
Message-ID: <67284.rc339219553@nixpkgs.nixlore.dev>
In-Reply-To: <67284.patch.e158e113a6b7@nixpkgs.nixlore.dev>
References: <67284@nixpkgs.nixlore.dev> <67284.patch.e158e113a6b7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67284#discussion_r339219553
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/gcc/8/default.nix b/pkgs/development/compilers/gcc/8/default.nix
> @@ -119,14 +119,15 @@ let version = "8.3.0";
> [...]
>  
>      bootstrap = targetPlatform == hostPlatform;
>  
>  in
>  
>  stdenv.mkDerivation ({
> -  name = "${name}${if stripped then "" else "-debug"}-${version}" + crossNameAddon;
> +  pname = crossNameAddon + "${name}${if stripped then "" else "-debug"}";

I see we were missing this as 2afd3c901e4d1038ae0ba93bd3765002b997e815 and 659363fb401a9916f8aa92f297f96c0584432dc7 must have crossed.
