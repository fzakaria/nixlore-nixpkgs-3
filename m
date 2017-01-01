From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libc++3.7: fix to use with clang 3.9
Date: Sun, 01 Jan 2017 20:22:59 +0000
Message-ID: <21541.rc94288461@nixpkgs.nixlore.dev>
In-Reply-To: <21541.rc94282903@nixpkgs.nixlore.dev>
References: <21541@nixpkgs.nixlore.dev> <21541.rc94282903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21541#discussion_r94288461
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/vim-plugins/default.nix b/pkgs/misc/vim-plugins/default.nix
> @@ -1309,27 +1309,29 @@ rec {
> [...]
>      propagatedBuildInputs = stdenv.lib.optional (!stdenv.isDarwin) rustracerd;
>  
>      patches = [
> -      ./patches/youcompleteme/1-top-cmake.patch
>        ./patches/youcompleteme/2-ycm-cmake.patch
>      ];
>  
> +    # YCM requires path to external libclang 3.9

But this is true
https://github.com/Valloric/YouCompleteMe/blob/master/README.md
```
YCM is designed to work with libclang version 3.9 or higher.
```
