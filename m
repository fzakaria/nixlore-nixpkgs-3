From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libc++3.7: fix to use with clang 3.9
Date: Sun, 01 Jan 2017 11:44:16 +0000
Message-ID: <21541.rc94282903@nixpkgs.nixlore.dev>
In-Reply-To: <21541@nixpkgs.nixlore.dev>
References: <21541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21541#discussion_r94282903
X-GitHub-Login: LnL7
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

Remove the version here to avoid confusion.
