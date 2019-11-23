From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] (compilers): add version and pname
Date: Sat, 23 Nov 2019 19:21:24 +0000
Message-ID: <67284.rc349885945@nixpkgs.nixlore.dev>
In-Reply-To: <67284.rc339219553@nixpkgs.nixlore.dev>
References: <67284@nixpkgs.nixlore.dev> <67284.rc339219553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67284#discussion_r349885945
X-GitHub-Login: Ericson2314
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

I messed this up recently too. Maybe we can finally fix it in this PR.
