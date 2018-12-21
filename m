From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ivan: 054 -> 055
Date: Fri, 21 Dec 2018 22:59:11 +0000
Message-ID: <52642.rc243709697@nixpkgs.nixlore.dev>
In-Reply-To: <52642.rc243684321@nixpkgs.nixlore.dev>
References: <52642@nixpkgs.nixlore.dev> <52642.rc243684321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52642#discussion_r243709697
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/ivan/default.nix b/pkgs/games/ivan/default.nix
> @@ -18,11 +18,8 @@ stdenv.mkDerivation rec {
>  
>    hardeningDisable = ["all"];
>  
> -  # To store bone and high score files in ~/.ivan of the current user
> -  patches = [./new.patch];
> -
>    # Enable wizard mode
> -  cmakeFlags = ["-DCMAKE_CXX_FLAGS=-DWIZARD" "-DFORCE_HOME_AS_STATE_DIR=ON"];

I actually [created this option](https://github.com/Attnam/ivan/pull/490), but now it's useless.
Because after some discussions ([#488](https://github.com/Attnam/ivan/issues/488), [#493](https://github.com/Attnam/ivan/issues/493)) it was decided to store all the data (including save, bone, highscore, config and temporary files) in the current user's `.ivan` directory. 
So I created new [PR](https://github.com/Attnam/ivan/pull/495), but IVAN devs created [their own](https://github.com/Attnam/ivan/pull/496). 
So the option still exists now, but it doesn't affect anything. Everything is already stored in the current user's `.ivan` directory by default.
