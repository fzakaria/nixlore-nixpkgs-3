From: "fare" <fare@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Update Gambit and Gerbil
Date: Fri, 10 Aug 2018 16:07:46 +0000
Message-ID: <44847.rc209309873@nixpkgs.nixlore.dev>
In-Reply-To: <44847.rc209168030@nixpkgs.nixlore.dev>
References: <44847@nixpkgs.nixlore.dev> <44847.rc209168030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44847#discussion_r209309873
X-GitHub-Login: fare
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/gambit/default.nix b/pkgs/development/compilers/gambit/default.nix
> @@ -1,7 +1,8 @@
>  { callPackage, fetchurl }:
>  
> -callPackage ./build.nix {
> +callPackage ./build.nix rec {
>    version = "4.8.9";
> +  git-version = "v${version}";

Well,

1- I include it by symmetry with gerbil, that actually uses it. I actually intended to use it in gambit in the very same way, but that requires changes to the gambit build system similar to those done in Gerbil, that haven't made it on top of my todo list yet.

2- It's somewhat useful for me to track the progress of gambit unstable, and needed by symmetry in the stable build, too.

3- If you object to it, I can make it a comment instead, until I get to modifying the gambit build system (and get the changes upstreamed).
