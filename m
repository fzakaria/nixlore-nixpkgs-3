From: "hamishmack" <hamishmack@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Fixes for macos
Date: Sun, 09 Apr 2017 05:10:51 +0000
Message-ID: <24700.rc110533079@nixpkgs.nixlore.dev>
In-Reply-To: <24700.rc110520766@nixpkgs.nixlore.dev>
References: <24700@nixpkgs.nixlore.dev> <24700.rc110520766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24700#discussion_r110533079
X-GitHub-Login: hamishmack
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/webkitgtk/2.14.nix b/pkgs/development/libraries/webkitgtk/2.14.nix
> @@ -32,29 +47,54 @@ stdenv.mkDerivation rec {
>  
>    # see if we can clean this up....
>  
> -  patches = [ ./finding-harfbuzz-icu.patch ];
> +  patches = [ ./finding-harfbuzz-icu.patch ]
> +  	++ optionals stdenv.isDarwin [
> +    ./PR-152650-2.patch

I don't think we can fetch them directly from macports if that is what you were suggesting.  I had to modify them slightly.  The macports patches are designed to work with `patch -p0`.  I had to add an extra directory to the paths to make them work with `patches` in nix (https://github.com/NixOS/nixpkgs/pull/24700/commits/90f4361fa0dc783c91b8bf2cdf1aefb204ce4893#diff-7e2407d988a384c067352687b99c845e is the commit with that change).
