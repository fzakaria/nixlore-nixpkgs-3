From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ncurses: 6.1-20190112 -> 6.2
Date: Thu, 13 Feb 2020 21:13:55 +0000
Message-ID: <80016.rc379121727@nixpkgs.nixlore.dev>
In-Reply-To: <80016.rc379028838@nixpkgs.nixlore.dev>
References: <80016@nixpkgs.nixlore.dev> <80016.rc379028838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80016#discussion_r379121727
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/ncurses/default.nix b/pkgs/development/libraries/ncurses/default.nix
> @@ -14,17 +14,17 @@
> [...]
>    name = "ncurses-${version}" + lib.optionalString (abiVersion == "5") "-abi5-compat";
>  
>    # We cannot use fetchFromGitHub (which calls fetchzip)
>    # because we need to be able to use fetchurlBoot.
>    src = let
>      # Note the version needs to be adjusted.
> -    rev = "acb4184f8f69fddd052a3daa8c8675f4bf8ce369";
> +    rev = "47d2fb4537d9ad5bb14f4810561a327930ca4280";

Done.
